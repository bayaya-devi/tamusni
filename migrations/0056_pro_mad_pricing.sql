-- Reference prices are MAD centimes. Proposed prices cannot initiate checkout.
CREATE TABLE pro_price_reference (
 id TEXT PRIMARY KEY, service TEXT NOT NULL, label TEXT NOT NULL,
 amount_mad_minor INTEGER NOT NULL CHECK(amount_mad_minor>0),
 seats INTEGER NOT NULL CHECK(seats>0), interval_unit TEXT NOT NULL CHECK(interval_unit IN ('once','month','year')),
 approval TEXT NOT NULL CHECK(approval IN ('validated','proposed','archived')),
 updated_at TEXT NOT NULL
);
INSERT INTO pro_price_reference VALUES
 ('premium-month','premium','Premium mensuel',2900,1,'month','validated','2027-01-02T00:00:00Z'),
 ('premium-year','premium','Premium annuel',24900,1,'year','proposed','2027-01-02T00:00:00Z'),
 ('premium-student','premium','Premium étudiant',14900,1,'year','proposed','2027-01-02T00:00:00Z'),
 ('business-10','business','Business 10',180000,10,'year','proposed','2027-01-02T00:00:00Z'),
 ('business-25','business','Business 25',400000,25,'year','proposed','2027-01-02T00:00:00Z'),
 ('business-50','business','Business 50',750000,50,'year','proposed','2027-01-02T00:00:00Z'),
 ('business-100','business','Business 100',1300000,100,'year','proposed','2027-01-02T00:00:00Z'),
 ('campus-50','campus','Campus 50',250000,50,'year','proposed','2027-01-02T00:00:00Z'),
 ('campus-100','campus','Campus 100',450000,100,'year','proposed','2027-01-02T00:00:00Z'),
 ('campus-250','campus','Campus 250',900000,250,'year','proposed','2027-01-02T00:00:00Z'),
 ('campus-500','campus','Campus 500',1500000,500,'year','proposed','2027-01-02T00:00:00Z');
CREATE TABLE pro_fx_rates (
 base TEXT NOT NULL, quote TEXT NOT NULL, rate_scaled INTEGER NOT NULL CHECK(rate_scaled>0),
 rate_date TEXT NOT NULL, source TEXT NOT NULL, fetched_at TEXT NOT NULL,
 PRIMARY KEY(base,quote,rate_date)
);
CREATE INDEX pro_fx_latest ON pro_fx_rates(base,quote,rate_date DESC);
CREATE TABLE pro_fx_refresh (id INTEGER PRIMARY KEY CHECK(id=1), next_at TEXT NOT NULL);
INSERT INTO pro_fx_refresh VALUES(1,'1970-01-01T00:00:00.000Z');
ALTER TABLE pro_accounts ADD COLUMN preferred_currency TEXT;
ALTER TABLE pro_price_reference ADD COLUMN max_mad_minor INTEGER;
ALTER TABLE pro_price_reference ADD COLUMN quote_only INTEGER NOT NULL DEFAULT 0;
INSERT INTO pro_price_reference(id,service,label,amount_mad_minor,seats,interval_unit,approval,updated_at,max_mad_minor,quote_only) VALUES
 ('intelligence-range','intelligence','Intelligence',50000,1,'month','proposed','2027-01-02T00:00:00Z',250000,1),
 ('sponsored-range','sponsored','Article sponsorisé',75000,1,'once','proposed','2027-01-02T00:00:00Z',200000,1);
