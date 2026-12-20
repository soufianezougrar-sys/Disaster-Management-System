-- Disaster Management System: Data Manipulation Language (DML)
-- PostgreSQL version for Supabase. Run after postgresql/schema.sql.


-- ============================================================
-- INSERT: sample records (48 rows in 10 tables)
-- ============================================================

INSERT INTO location (location_id, city, district, address, latitude, longitude) VALUES
(1, 'Nicosia',   'Central', 'Nicosia, Cyprus',   NULL, NULL),
(2, 'Kyrenia',   'Central', 'Kyrenia, Cyprus',   NULL, NULL),
(3, 'Famagusta', 'Central', 'Famagusta, Cyprus', NULL, NULL),
(4, 'Limassol',  'Central', 'Limassol, Cyprus',  NULL, NULL);

INSERT INTO disaster
(disaster_id, disaster_name, disaster_type, severity, start_date, end_date, status, location_id) VALUES
(1, 'Nicosia Flood',        'Flood',      'Critical', '2026-12-19', NULL, 'Active', 1),
(2, 'Kyrenia Wildfire',     'Wildfire',   'High',     '2026-12-19', NULL, 'Active', 2),
(3, 'Famagusta Earthquake', 'Earthquake', 'Medium',   '2026-12-19', NULL, 'Active', 3),
(4, 'Limassol Storm',       'Storm',      'High',     '2026-12-19', NULL, 'Active', 4);

INSERT INTO incident_report
(report_id, disaster_id, location_id, report_date, description, priority, status) VALUES
(1, 1, 1, '2026-12-19 19:01:10', 'Residential area flooded',    'Critical', 'Pending'),
(2, 1, 1, '2026-12-19 19:01:10', 'Roads blocked by water',      'High',     'Pending'),
(3, 1, 1, '2026-12-19 19:01:10', 'People trapped in buildings', 'Critical', 'Pending'),
(4, 2, 2, '2026-12-19 19:01:10', 'Wildfire approaching homes',  'High',     'Pending'),
(5, 2, 2, '2026-12-19 19:01:10', 'Smoke affecting residents',   'Medium',   'Pending'),
(6, 3, 3, '2026-12-19 19:01:10', 'Building damage reported',    'High',     'Pending'),
(7, 4, 4, '2026-12-19 19:01:10', 'Trees blocking roads',        'Medium',   'Pending');

INSERT INTO response_team
(team_id, team_name, team_type, contact_number, availability_status) VALUES
(1, 'Alpha Rescue',   'Rescue',       '000-1001', 'Busy'),
(2, 'Medical Unit',   'Medical',      '000-1002', 'Busy'),
(3, 'Fire Unit',      'Firefighting', '000-1003', 'Busy'),
(4, 'Logistics Team', 'Logistics',    '000-1004', 'Available');

INSERT INTO team_member (member_id, team_id, full_name, role, phone_number) VALUES
(1, 1, 'Ahmed Hassan',  'Team Leader',       NULL),
(2, 1, 'John Smith',    'Rescuer',           NULL),
(3, 2, 'Sara Ali',      'Doctor',            NULL),
(4, 2, 'Adam Brown',    'Paramedic',         NULL),
(5, 3, 'Mohammed Omar', 'Firefighter',       NULL),
(6, 4, 'David Lee',     'Logistics Officer', NULL);

INSERT INTO victim
(victim_id, report_id, full_name, age, gender, medical_condition, victim_status) VALUES
(1, 1, 'Ali Hassan',   25, 'Male',   'Stable',         'Rescued'),
(2, 1, 'Sara Ahmed',   32, 'Female', 'Injury',         'Injured'),
(3, 2, 'John Adams',   40, 'Male',   'Unknown',        'Missing'),
(4, 3, 'Mary Brown',   28, 'Female', 'Stable',         'Rescued'),
(5, 4, 'Omar Khaled',  35, 'Male',   'Smoke exposure', 'Injured'),
(6, 6, 'David Wilson', 50, 'Male',   'Unknown',        'Missing');

INSERT INTO shelter
(shelter_id, location_id, shelter_name, capacity, current_occupancy, status) VALUES
(1, 1, 'Nicosia Emergency Shelter', 200, 150, 'Open'),
(2, 2, 'Kyrenia Community Shelter', 100,  60, 'Open'),
(3, 3, 'Famagusta Relief Center',   150, 150, 'Full'),
(4, 4, 'Limassol Emergency Center', 120,  45, 'Open');

INSERT INTO resource (resource_id, resource_name, category, unit) VALUES
(1, 'Drinking Water', 'Essential Supplies', 'Bottles'),
(2, 'Food Packages',  'Food',               'Packages'),
(3, 'Blankets',       'Shelter Supplies',   'Pieces'),
(4, 'Medical Kits',   'Medical',            'Kits');

INSERT INTO dispatch
(dispatch_id, report_id, team_id, dispatch_time, arrival_time, completion_time, status) VALUES
(1, 1, 1, '08:00', '08:20', '10:00', 'Completed'),
(2, 1, 2, '08:10', '08:25', NULL,    'Arrived'),
(3, 4, 3, '09:00', '09:30', NULL,    'Arrived'),
(4, 6, 1, '10:00', NULL,    NULL,    'Dispatched');

INSERT INTO resource_allocation
(allocation_id, resource_id, shelter_id, dispatch_id, quantity, allocation_date) VALUES
(1, 1, 1,    NULL, 500, '2026-12-19'),
(2, 2, 1,    NULL, 200, '2026-12-19'),
(3, 3, 2,    NULL, 100, '2026-12-19'),
(4, 4, 3,    NULL,  50, '2026-12-19'),
(5, 1, NULL, 1,    100, '2026-12-19');

-- ============================================================
-- UPDATE: correct and complete existing records
-- ============================================================

-- Fill in the GPS coordinates of each city (they were unknown at insert time)
UPDATE location SET latitude = 35.1856, longitude = 33.3823 WHERE location_id = 1;
UPDATE location SET latitude = 35.3364, longitude = 33.3199 WHERE location_id = 2;
UPDATE location SET latitude = 35.1174, longitude = 33.9417 WHERE location_id = 3;
UPDATE location SET latitude = 34.7071, longitude = 33.0226 WHERE location_id = 4;

-- The Logistics Team received a new contact number
UPDATE response_team
SET contact_number = '000-2004'
WHERE team_id = 4;

-- ============================================================
-- DELETE: remove a duplicate record entered by mistake
-- ============================================================

-- A volunteer accidentally reported John Adams a second time
INSERT INTO victim
(victim_id, report_id, full_name, age, gender, medical_condition, victim_status) VALUES
(7, 2, 'John Adams', 40, 'Male', 'Unknown', 'Missing');

-- Delete the duplicate so each victim is recorded once
DELETE FROM victim
WHERE victim_id = 7;
