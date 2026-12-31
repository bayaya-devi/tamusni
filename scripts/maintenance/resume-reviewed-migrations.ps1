param([Parameter(Mandatory=$true)][string]$ExpectedCommit)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$state = Join-Path $env:LOCALAPPDATA 'Tamusni-maintenance-resume'
New-Item -ItemType Directory -Force -Path $state | Out-Null
$log = Join-Path $state 'resume.log'
$done = Join-Path $state ("completed-" + $ExpectedCommit + ".txt")
function Write-ResumeLog([string]$Message) {
  Add-Content -LiteralPath $log -Value ("{0:o} {1}" -f [DateTime]::UtcNow, $Message)
}
if (Test-Path -LiteralPath $done) { exit 0 }
Push-Location -LiteralPath $root
try {
  $actual = (& git rev-parse HEAD).Trim()
  if ($LASTEXITCODE -ne 0 -or $actual -ne $ExpectedCommit) {
    Write-ResumeLog 'Stopped: repository commit changed.'
    exit 1
  }
  & git diff --quiet HEAD -- migrations
  if ($LASTEXITCODE -ne 0) { Write-ResumeLog 'Stopped: migrations modified locally.'; exit 1 }
  $env:CI = 'true'
  $result = & node node_modules/wrangler/bin/wrangler.js d1 migrations apply tamusni-production --remote 2>&1
  $code = $LASTEXITCODE
  if ($code -ne 0) {
    Write-ResumeLog ("Migration failed, exit {0}. Will retry within the scheduled window." -f $code)
    exit $code
  }
  $query = "WITH languages(locale) AS (VALUES ('fr'),('ar'),('en'),('es'),('pt')) SELECT l.locale,COUNT(s.content_id) AS ready,COUNT(c.id) AS total FROM languages l CROSS JOIN content_items c LEFT JOIN content_translation_status s ON s.content_id=c.id AND s.locale=l.locale AND s.status='ready' WHERE c.status='published' AND c.published_at<=strftime('%Y-%m-%dT%H:%M:%fZ','now') GROUP BY l.locale"
  $audit = & node node_modules/wrangler/bin/wrangler.js d1 execute tamusni-production --remote --json --command $query 2>&1
  if ($LASTEXITCODE -ne 0) { Write-ResumeLog 'Translation audit query failed.'; exit 1 }
  $parsed = ($audit -join "`n") | ConvertFrom-Json
  $rows = @($parsed[0].results)
  if ($rows.Count -ne 5 -or @($rows | Where-Object { $_.total -eq 0 -or $_.ready -ne $_.total }).Count -gt 0) {
    Write-ResumeLog 'Translation audit did not confirm all public locales.'
    exit 1
  }
  Write-ResumeLog 'All public locales confirmed in D1.'
  foreach ($path in @('/fr/','/ar/','/en/','/es/','/pt/')) {
    $response = Invoke-WebRequest -Uri ("https://tamusni.science" + $path) -TimeoutSec 45 -UseBasicParsing
    if ($response.StatusCode -ne 200 -or $response.Headers['X-Tamusni-Read-Only']) {
      Write-ResumeLog ("Production check not yet healthy: " + $path)
      exit 1
    }
  }
  Set-Content -LiteralPath $done -Value ([DateTime]::UtcNow.ToString('o'))
  Write-ResumeLog 'Migrations applied and public home pages verified.'
} catch {
  Write-ResumeLog ("Resume failed: " + $_.Exception.Message)
  exit 1
} finally {
  Pop-Location
}
