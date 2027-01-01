-- Additive. Existing TAMUSNI users and Business campaigns remain untouched.
CREATE TABLE pro_accounts (
 id TEXT PRIMARY KEY, email TEXT NOT NULL UNIQUE, name TEXT NOT NULL, password_hash TEXT NOT NULL,
 locale TEXT NOT NULL DEFAULT 'fr', profile_type TEXT NOT NULL CHECK(profile_type IN ('individual','company','education','institution','advertiser')),
 verified_at TEXT, session_version INTEGER NOT NULL DEFAULT 1, mfa_secret TEXT, created_at TEXT NOT NULL, updated_at TEXT NOT NULL
);
CREATE TABLE pro_sessions (
 token_hash TEXT PRIMARY KEY, account_id TEXT NOT NULL REFERENCES pro_accounts(id) ON DELETE CASCADE,
 version INTEGER NOT NULL, mfa INTEGER NOT NULL DEFAULT 0, expires_at TEXT NOT NULL, created_at TEXT NOT NULL
);
CREATE INDEX pro_sessions_account ON pro_sessions(account_id);
CREATE TABLE pro_challenges (
 token_hash TEXT PRIMARY KEY, account_id TEXT NOT NULL REFERENCES pro_accounts(id) ON DELETE CASCADE,
 purpose TEXT NOT NULL, payload TEXT, expires_at TEXT NOT NULL, used_at TEXT, created_at TEXT NOT NULL
);
CREATE INDEX pro_challenges_account ON pro_challenges(account_id,purpose,created_at);
CREATE TABLE pro_admins (account_id TEXT PRIMARY KEY REFERENCES pro_accounts(id) ON DELETE CASCADE);
CREATE TABLE pro_organizations (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, kind TEXT NOT NULL CHECK(kind IN ('company','education','institution','advertiser')),
 verification TEXT NOT NULL DEFAULT 'pending' CHECK(verification IN ('pending','verified','suspended')), created_at TEXT NOT NULL
);
CREATE TABLE pro_members (
 organization_id TEXT NOT NULL REFERENCES pro_organizations(id) ON DELETE CASCADE,
 account_id TEXT NOT NULL REFERENCES pro_accounts(id) ON DELETE CASCADE,
 role TEXT NOT NULL CHECK(role IN ('owner','manager','member','student','teacher')),
 PRIMARY KEY(organization_id,account_id)
);
CREATE TABLE pro_invitations (
 token_hash TEXT PRIMARY KEY, organization_id TEXT NOT NULL REFERENCES pro_organizations(id),
 email TEXT NOT NULL, role TEXT NOT NULL CHECK(role IN ('manager','member','student','teacher')),
 expires_at TEXT NOT NULL, accepted_at TEXT, created_by TEXT NOT NULL REFERENCES pro_accounts(id)
);
CREATE TABLE pro_products (
 id TEXT PRIMARY KEY, service TEXT NOT NULL CHECK(service IN ('premium','business','campus','intelligence','advertising','sponsored')),
 label TEXT NOT NULL, amount_minor INTEGER NOT NULL CHECK(amount_minor>0), currency TEXT NOT NULL CHECK(currency='EUR'),
 seats INTEGER NOT NULL DEFAULT 1 CHECK(seats>0), duration_days INTEGER NOT NULL DEFAULT 0 CHECK(duration_days>=0),
 interval_unit TEXT NOT NULL CHECK(interval_unit IN ('once','month','year')),
 environment TEXT NOT NULL DEFAULT 'sandbox' CHECK(environment IN ('sandbox','live')),
 paypal_plan_id TEXT, quote_id TEXT UNIQUE, enabled INTEGER NOT NULL DEFAULT 0, approved_at TEXT, created_at TEXT NOT NULL
);
CREATE TABLE pro_orders (
 id TEXT PRIMARY KEY, account_id TEXT NOT NULL REFERENCES pro_accounts(id), organization_id TEXT REFERENCES pro_organizations(id),
 product_id TEXT NOT NULL REFERENCES pro_products(id), amount_minor INTEGER NOT NULL, currency TEXT NOT NULL,
 environment TEXT NOT NULL, provider_id TEXT UNIQUE, status TEXT NOT NULL DEFAULT 'created',
 request_key TEXT NOT NULL UNIQUE, created_at TEXT NOT NULL, updated_at TEXT NOT NULL
);
CREATE TABLE pro_transactions (
 id TEXT PRIMARY KEY, order_id TEXT NOT NULL REFERENCES pro_orders(id), provider_id TEXT NOT NULL UNIQUE,
 event_type TEXT NOT NULL, gross_minor INTEGER NOT NULL, fee_minor INTEGER, net_minor INTEGER,
 currency TEXT NOT NULL, status TEXT NOT NULL, created_at TEXT NOT NULL
);
CREATE TABLE pro_webhook_events (id TEXT PRIMARY KEY, event_type TEXT NOT NULL, processed_at TEXT NOT NULL);
CREATE TABLE pro_entitlements (
 id TEXT PRIMARY KEY, order_id TEXT NOT NULL UNIQUE REFERENCES pro_orders(id), account_id TEXT NOT NULL REFERENCES pro_accounts(id),
 organization_id TEXT REFERENCES pro_organizations(id), service TEXT NOT NULL, seats INTEGER NOT NULL,
 starts_at TEXT NOT NULL, ends_at TEXT, status TEXT NOT NULL CHECK(status IN ('active','suspended','expired','cancelled'))
);
CREATE TABLE pro_seats (
 entitlement_id TEXT NOT NULL REFERENCES pro_entitlements(id), account_id TEXT NOT NULL REFERENCES pro_accounts(id),
 assigned_at TEXT NOT NULL, revoked_at TEXT, PRIMARY KEY(entitlement_id,account_id)
);
CREATE TABLE pro_requests (
 id TEXT PRIMARY KEY, account_id TEXT NOT NULL REFERENCES pro_accounts(id), organization_id TEXT REFERENCES pro_organizations(id),
 service TEXT NOT NULL, brief TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'submitted', quote_minor INTEGER,
 currency TEXT NOT NULL DEFAULT 'EUR', created_at TEXT NOT NULL, updated_at TEXT NOT NULL
);
CREATE TABLE pro_documents (
 id TEXT PRIMARY KEY, order_id TEXT NOT NULL UNIQUE REFERENCES pro_orders(id), reference TEXT NOT NULL UNIQUE, issued_at TEXT NOT NULL
);
CREATE TABLE pro_watch_configs (
 id TEXT PRIMARY KEY, organization_id TEXT NOT NULL REFERENCES pro_organizations(id), criteria_json TEXT NOT NULL,
 frequency TEXT NOT NULL, next_at TEXT NOT NULL, notify_email INTEGER NOT NULL DEFAULT 0, lease_until TEXT, status TEXT NOT NULL DEFAULT 'paused'
);
CREATE TABLE pro_reports (
 id TEXT PRIMARY KEY, config_id TEXT NOT NULL REFERENCES pro_watch_configs(id), period_key TEXT NOT NULL,
 body TEXT NOT NULL, sources_json TEXT NOT NULL, created_at TEXT NOT NULL, UNIQUE(config_id,period_key)
);
CREATE TABLE pro_audit (
 id TEXT PRIMARY KEY, actor_id TEXT, action TEXT NOT NULL, target_id TEXT, created_at TEXT NOT NULL
);
CREATE TABLE pro_mail_outbox (
 id TEXT PRIMARY KEY, account_id TEXT REFERENCES pro_accounts(id), template TEXT NOT NULL,
 payload_json TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'pending', attempts INTEGER NOT NULL DEFAULT 0,
 next_at TEXT NOT NULL, created_at TEXT NOT NULL, lease_until TEXT, expires_at TEXT NOT NULL, sent_at TEXT
);
CREATE TABLE pro_resources (
 id TEXT PRIMARY KEY, service TEXT NOT NULL CHECK(service IN ('premium','business','campus','intelligence')),
 kind TEXT NOT NULL CHECK(kind IN ('dossier','analysis','comparison','library','worksheet','glossary','quiz','newsletter','alert')),
 locale TEXT NOT NULL CHECK(locale IN ('fr','ar','en','es','pt')), title TEXT NOT NULL, body TEXT NOT NULL,
 status TEXT NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','published')), created_at TEXT NOT NULL, updated_at TEXT NOT NULL
);
CREATE INDEX pro_resources_public ON pro_resources(service,locale,status);
CREATE TABLE pro_campaigns (
 id TEXT PRIMARY KEY, order_id TEXT NOT NULL UNIQUE REFERENCES pro_orders(id), organization_id TEXT NOT NULL REFERENCES pro_organizations(id),
 kind TEXT NOT NULL CHECK(kind IN ('advertising','sponsored')), title TEXT NOT NULL, description TEXT NOT NULL,
 destination_url TEXT, image_url TEXT, starts_at TEXT NOT NULL, ends_at TEXT NOT NULL,
 status TEXT NOT NULL DEFAULT 'review' CHECK(status IN ('review','approved','suspended','rejected')),
 created_at TEXT NOT NULL, updated_at TEXT NOT NULL
);
CREATE TABLE pro_campaign_events (
 event_key TEXT PRIMARY KEY, campaign_id TEXT NOT NULL REFERENCES pro_campaigns(id), kind TEXT NOT NULL CHECK(kind IN ('impression','click')),
 created_at TEXT NOT NULL
);
CREATE INDEX pro_campaign_active ON pro_campaigns(status,starts_at,ends_at);
