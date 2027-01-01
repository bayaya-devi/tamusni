import json
import sys
from xml.sax.saxutils import escape
from reportlab.lib import colors
from reportlab.lib.styles import getSampleStyleSheet
from reportlab.lib.units import cm
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer

data=json.load(open(sys.argv[1],encoding="utf-8"))
styles=getSampleStyleSheet()
story=[]
def line(value,style="BodyText"):
    story.append(Paragraph(escape(str(value)),styles[style]))
    story.append(Spacer(1,0.15*cm))
line("TAMUSNI — Contrôle "+data["kind"],"Title")
line("Échéance UTC : "+data["scheduledAt"])
line("Rapport généré UTC : "+data["generatedAt"])
line("Résultat : "+data["outcome"],"Heading2")
line("Commit contrôlé : "+str(data.get("commit","inconnu")))
if data["kind"]=="editorial":
    for key,label in [("versionsSeen","Versions recensées"),("versionsChecked","Versions contrôlées"),("unchanged","Versions inchangées")]:
        line(label+" : "+str(data.get(key,0)))
    for locale,count in data.get("byLocale",{}).items():
        line(locale+" : "+str(count))
else:
    for check in data.get("checks",[]):
        line(str(check["name"])+" : "+("OK" if check["ok"] else "erreur"))
line("Anomalies et actions","Heading2")
for issue in data.get("issues",[]):
    line(json.dumps(issue,ensure_ascii=False) if isinstance(issue,dict) else issue)
if not data.get("issues"):
    line("Aucune anomalie détectée par les contrôles exécutés.")
line("Périmètre et limites","Heading2")
for item in data.get("coverage",[]):
    line(item)
line("Prochaine échéance locale : "+("lendemain à 03 h" if data["kind"]=="technical" else "dimanche suivant à 04 h")+" (Africa/Casablanca).")
SimpleDocTemplate(sys.argv[2],title="Rapport TAMUSNI").build(story)
