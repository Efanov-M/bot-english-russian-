INSERT INTO categories (name) VALUES
('Airport'),
('Hotel'),
('Restaurant'),
('Taxi'),
('Train'),
('Bus'),
('Shopping'),
('Hospital'),
('Police'),
('Internet')
ON CONFLICT (name) DO NOTHING;