ALTER TABLE pro_products ADD COLUMN reference_price_id TEXT REFERENCES pro_price_reference(id);
ALTER TABLE pro_products ADD COLUMN reference_mad_minor INTEGER;
ALTER TABLE pro_products ADD COLUMN fx_rate_scaled INTEGER;
ALTER TABLE pro_products ADD COLUMN fx_rate_date TEXT;
CREATE INDEX pro_products_reference ON pro_products(reference_price_id,environment,enabled);
