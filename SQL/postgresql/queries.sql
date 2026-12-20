-- Disaster Management System: 15 SQL queries
-- PostgreSQL version for Supabase. Run after postgresql/schema.sql and postgresql/data.sql.
-- Identical to queries/queries.sql except Query 13 (julianday() exists only in SQLite).

-- QUERY 1: List disasters with their locations (INNER JOIN)
SELECT
    d.disaster_name,
    d.disaster_type,
    d.severity,
    l.city,
    d.status
FROM disaster d
INNER JOIN location l
ON d.location_id = l.location_id;

-- QUERY 2: Incident reports with disaster and location details (two JOINs)
SELECT
    ir.report_id,
    d.disaster_name,
    l.city,
    ir.description,
    ir.priority,
    ir.report_date
FROM incident_report ir
JOIN disaster d
ON ir.disaster_id = d.disaster_id
JOIN location l
ON ir.location_id = l.location_id;

-- QUERY 3: Critical disasters, newest first (WHERE, ORDER BY)
SELECT
    disaster_name,
    disaster_type,
    severity,
    status
FROM disaster
WHERE severity = 'Critical'
ORDER BY start_date DESC;

-- QUERY 4: Number of disasters by type (COUNT, GROUP BY)
SELECT
    disaster_type,
    COUNT(*) AS total_disasters
FROM disaster
GROUP BY disaster_type
ORDER BY total_disasters DESC;

-- QUERY 5: Number of victims by status (COUNT, GROUP BY)
SELECT
    victim_status,
    COUNT(*) AS total_victims
FROM victim
GROUP BY victim_status
ORDER BY total_victims DESC;

-- QUERY 6: Available places in shelters that are not full (arithmetic)
SELECT
    shelter_name,
    capacity,
    current_occupancy,
    capacity - current_occupancy AS available_places
FROM shelter
WHERE current_occupancy < capacity
ORDER BY available_places DESC;

-- QUERY 7: Average occupancy and occupancy percentage (AVG, ROUND, NULLIF)
SELECT
    ROUND(AVG(current_occupancy), 2)
        AS average_occupancy,
    ROUND(AVG(
        100.0 * current_occupancy / NULLIF(capacity, 0)
    ), 2) AS average_occupancy_percentage
FROM shelter;

-- QUERY 8: Number of dispatches per response team (LEFT JOIN, COUNT)
SELECT
    rt.team_name,
    COUNT(d.dispatch_id) AS total_dispatches
FROM response_team rt
LEFT JOIN dispatch d
ON rt.team_id = d.team_id
GROUP BY rt.team_id, rt.team_name
ORDER BY total_dispatches DESC;

-- QUERY 9: Total resources allocated to each shelter (SUM, GROUP BY, JOINs)
SELECT
    s.shelter_name,
    r.resource_name,
    SUM(ra.quantity) AS total_allocated
FROM resource_allocation ra
JOIN shelter s
ON ra.shelter_id = s.shelter_id
JOIN resource r
ON ra.resource_id = r.resource_id
GROUP BY s.shelter_id, r.resource_id;

-- QUERY 10: Disasters with more than two incident reports (HAVING)
SELECT
    d.disaster_name,
    COUNT(ir.report_id) AS total_reports
FROM disaster d
JOIN incident_report ir
ON d.disaster_id = ir.disaster_id
GROUP BY d.disaster_id
HAVING COUNT(ir.report_id) > 2;

-- QUERY 11: Response teams that have never been dispatched (LEFT JOIN, IS NULL)
SELECT
    rt.team_id,
    rt.team_name
FROM response_team AS rt
LEFT JOIN dispatch AS d
    ON d.team_id = rt.team_id
WHERE d.dispatch_id IS NULL;

-- QUERY 12: Most recent incident reports (subquery, MAX)
SELECT
    report_id,
    description,
    report_date,
    priority
FROM incident_report
WHERE report_date = (
    SELECT MAX(report_date)
    FROM incident_report
);

-- QUERY 13: Average response time in minutes (date/time functions: ::time, EXTRACT)
SELECT
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (arrival_time::time - dispatch_time::time)) / 60
        ), 2
    ) AS average_response_minutes
FROM dispatch
WHERE arrival_time IS NOT NULL;

-- QUERY 14: Team members and roles in uppercase (string function UPPER, JOIN)
SELECT
    UPPER(tm.full_name) AS member_name,
    rt.team_name,
    UPPER(tm.role) AS member_role
FROM team_member tm
JOIN response_team rt
ON tm.team_id = rt.team_id
ORDER BY tm.full_name;

-- QUERY 15: Shelters with above-average occupancy (subquery, AVG)
SELECT
    shelter_name,
    current_occupancy
FROM shelter
WHERE current_occupancy > (
    SELECT AVG(current_occupancy)
    FROM shelter
)
ORDER BY current_occupancy DESC;
