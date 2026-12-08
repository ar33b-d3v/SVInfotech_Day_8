INSERT INTO users
(full_name, email, password_hash, role)
VALUES
('Admin User', 'admin@example.com', 'DEV_ONLY_NOT_A_REAL_HASH', 'admin'),
('Rahul Sharma', 'rahul@example.com', 'DEV_ONLY_NOT_A_REAL_HASH', 'technician'),
('Amit Das', 'amit@example.com', 'DEV_ONLY_NOT_A_REAL_HASH', 'employee'),
('Priya Singh', 'priya@example.com', 'DEV_ONLY_NOT_A_REAL_HASH', 'employee');

INSERT INTO assets
(asset_tag, asset_name, category, serial_number, status, location, purchase_date)
VALUES

('AST-001', 'Dell Latitude Laptop', 'Laptop',
 'DELL1001', 'Assigned', 'Office A', '2025-01-10'),

('AST-002', 'HP LaserJet Printer', 'Printer',
 'HP2001', 'Available', 'Office B', '2025-03-15'),

('AST-003', 'Epson Projector', 'Projector',
 'EP3001', 'Maintenance', 'Conference Room', '2024-11-20');

INSERT INTO allocations
(asset_id, user_id, allocated_by, status)
VALUES

(1, 3, 1, 'Active'),

(2, 4, 1, 'Active');

INSERT INTO maintenance
(asset_id, scheduled_by, assigned_to,
 maintenance_type, scheduled_date, description, status)
VALUES

(1, 1, 2, 'Preventive',
 '2026-12-15', 'Quarterly laptop inspection', 'Scheduled'),

(3, 1, 2, 'Corrective',
 '2026-12-10', 'Projector display issue', 'In Progress');

INSERT INTO tickets
(ticket_number, asset_id, reported_by, assigned_to,
 title, description, priority, status)
VALUES

('TKT-001', 1, 3, 2,
 'Laptop overheating',
 'Laptop temperature is unusually high',
 'High', 'Open'),

('TKT-002', 3, 4, 2,
 'Projector not displaying',
 'Projector is not displaying output correctly',
 'Critical', 'In Progress');