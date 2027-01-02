-- Existing quotes require explicit terms before acceptance.
ALTER TABLE pro_requests ADD COLUMN quote_seats INTEGER;
ALTER TABLE pro_requests ADD COLUMN quote_duration_days INTEGER;
