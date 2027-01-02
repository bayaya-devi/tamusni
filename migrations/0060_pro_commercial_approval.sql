-- Direction approved these fixed prices and indicative quote ranges.
UPDATE pro_price_reference SET approval='validated',updated_at='2027-01-02T00:00:00Z' WHERE approval='proposed';
CREATE TABLE pro_student_eligibility (
 account_id TEXT PRIMARY KEY REFERENCES pro_accounts(id) ON DELETE CASCADE,
 status TEXT NOT NULL CHECK(status IN ('requested','verified','declined')),
 requested_at TEXT NOT NULL, verified_by TEXT REFERENCES pro_accounts(id), expires_at TEXT, updated_at TEXT NOT NULL
);
-- Draft commercial products retain the reference and a dated EUR snapshot.
-- They cannot be purchased until provider plans and final authorization exist.
WITH ids(ref,id) AS (VALUES
 ('premium-month','10000000-0000-4000-8000-000000000001'),('premium-year','10000000-0000-4000-8000-000000000002'),
 ('premium-student','10000000-0000-4000-8000-000000000003'),('business-10','10000000-0000-4000-8000-000000000004'),
 ('business-25','10000000-0000-4000-8000-000000000005'),('business-50','10000000-0000-4000-8000-000000000006'),
 ('business-100','10000000-0000-4000-8000-000000000007'),('campus-50','10000000-0000-4000-8000-000000000008'),
 ('campus-100','10000000-0000-4000-8000-000000000009'),('campus-250','10000000-0000-4000-8000-000000000010'),
 ('campus-500','10000000-0000-4000-8000-000000000011')),
 fx AS (SELECT rate_scaled,rate_date FROM pro_fx_rates WHERE base='MAD' AND quote='EUR'
 AND julianday(rate_date)>=julianday('now','-7 days') ORDER BY rate_date DESC LIMIT 1)
INSERT OR IGNORE INTO pro_products(id,service,label,amount_minor,currency,seats,duration_days,interval_unit,environment,
 enabled,created_at,reference_price_id,reference_mad_minor,fx_rate_scaled,fx_rate_date)
 SELECT ids.id,r.service,r.label,(r.amount_mad_minor*fx.rate_scaled+50000000)/100000000,'EUR',r.seats,
 CASE r.interval_unit WHEN 'month' THEN 31 ELSE 366 END,r.interval_unit,'live',0,
 strftime('%Y-%m-%dT%H:%M:%fZ','now'),r.id,r.amount_mad_minor,fx.rate_scaled,fx.rate_date
 FROM ids JOIN pro_price_reference r ON r.id=ids.ref CROSS JOIN fx
 WHERE NOT EXISTS(SELECT 1 FROM pro_products p WHERE p.reference_price_id=r.id AND p.environment='live');
