-- Disaster Management System: Data Definition Language (DDL)
-- PostgreSQL version for Supabase (SQL Editor). Run this file first.


-- 1. LOCATION
CREATE TABLE location (
    location_id INTEGER PRIMARY KEY,
    city        TEXT NOT NULL,
    district    TEXT,
    address     TEXT,
    latitude    REAL,
    longitude   REAL
);

-- 2. DISASTER
CREATE TABLE disaster (
    disaster_id   INTEGER PRIMARY KEY,
    disaster_name TEXT NOT NULL,
    disaster_type TEXT NOT NULL,
    severity      TEXT NOT NULL
        CHECK (severity IN ('Low', 'Medium', 'High', 'Critical')),
    start_date    TEXT NOT NULL,
    end_date      TEXT,
    status        TEXT NOT NULL DEFAULT 'Active'
        CHECK (status IN ('Active', 'Under Control', 'Resolved')),
    location_id   INTEGER NOT NULL,
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- 3. INCIDENT_REPORT
CREATE TABLE incident_report (
    report_id   INTEGER PRIMARY KEY,
    disaster_id INTEGER NOT NULL,
    location_id INTEGER NOT NULL,
    report_date TEXT NOT NULL DEFAULT to_char(now(), 'YYYY-MM-DD HH24:MI:SS'),
    description TEXT NOT NULL,
    priority    TEXT NOT NULL
        CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    status      TEXT NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending', 'In Progress', 'Resolved', 'Cancelled')),
    FOREIGN KEY (disaster_id) REFERENCES disaster(disaster_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- 4. RESPONSE_TEAM
CREATE TABLE response_team (
    team_id             INTEGER PRIMARY KEY,
    team_name           TEXT NOT NULL,
    team_type           TEXT NOT NULL,
    contact_number      TEXT,
    availability_status TEXT NOT NULL DEFAULT 'Available'
        CHECK (availability_status IN ('Available', 'Busy', 'Unavailable'))
);

-- 5. TEAM_MEMBER
CREATE TABLE team_member (
    member_id    INTEGER PRIMARY KEY,
    team_id      INTEGER NOT NULL,
    full_name    TEXT NOT NULL,
    role         TEXT NOT NULL,
    phone_number TEXT,
    FOREIGN KEY (team_id) REFERENCES response_team(team_id)
);

-- 6. VICTIM
CREATE TABLE victim (
    victim_id         INTEGER PRIMARY KEY,
    report_id         INTEGER NOT NULL,
    full_name         TEXT NOT NULL,
    age               INTEGER CHECK (age IS NULL OR age >= 0),
    gender            TEXT,
    medical_condition TEXT,
    victim_status     TEXT NOT NULL
        CHECK (victim_status IN ('Missing', 'Injured', 'Rescued', 'Deceased')),
    FOREIGN KEY (report_id) REFERENCES incident_report(report_id)
);

-- 7. SHELTER
CREATE TABLE shelter (
    shelter_id        INTEGER PRIMARY KEY,
    location_id       INTEGER NOT NULL,
    shelter_name      TEXT NOT NULL,
    capacity          INTEGER NOT NULL CHECK (capacity >= 0),
    current_occupancy INTEGER NOT NULL DEFAULT 0
        CHECK (current_occupancy >= 0 AND current_occupancy <= capacity),
    status            TEXT NOT NULL DEFAULT 'Open'
        CHECK (status IN ('Open', 'Full', 'Closed')),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- 8. RESOURCE
CREATE TABLE resource (
    resource_id   INTEGER PRIMARY KEY,
    resource_name TEXT NOT NULL,
    category      TEXT NOT NULL,
    unit          TEXT NOT NULL
);

-- 9. DISPATCH
CREATE TABLE dispatch (
    dispatch_id     INTEGER PRIMARY KEY,
    report_id       INTEGER NOT NULL,
    team_id         INTEGER NOT NULL,
    dispatch_time   TEXT NOT NULL,
    arrival_time    TEXT,
    completion_time TEXT,
    status          TEXT NOT NULL DEFAULT 'Dispatched'
        CHECK (status IN ('Dispatched', 'Arrived', 'Completed', 'Cancelled')),
    CHECK (arrival_time IS NULL OR arrival_time >= dispatch_time),
    CHECK (completion_time IS NULL OR
           (arrival_time IS NOT NULL AND completion_time >= arrival_time)),
    FOREIGN KEY (report_id) REFERENCES incident_report(report_id),
    FOREIGN KEY (team_id) REFERENCES response_team(team_id)
);

-- 10. RESOURCE_ALLOCATION
-- Each allocation goes to exactly one target: a shelter OR a dispatch.
CREATE TABLE resource_allocation (
    allocation_id   INTEGER PRIMARY KEY,
    resource_id     INTEGER NOT NULL,
    shelter_id      INTEGER,
    dispatch_id     INTEGER,
    quantity        REAL NOT NULL CHECK (quantity > 0),
    allocation_date TEXT NOT NULL DEFAULT to_char(current_date, 'YYYY-MM-DD'),
    CHECK (
        (shelter_id IS NOT NULL AND dispatch_id IS NULL)
        OR
        (shelter_id IS NULL AND dispatch_id IS NOT NULL)
    ),
    FOREIGN KEY (resource_id) REFERENCES resource(resource_id),
    FOREIGN KEY (shelter_id) REFERENCES shelter(shelter_id),
    FOREIGN KEY (dispatch_id) REFERENCES dispatch(dispatch_id)
);

-- Indexes on foreign-key columns
CREATE INDEX idx_disaster_location   ON disaster(location_id);
CREATE INDEX idx_report_disaster     ON incident_report(disaster_id);
CREATE INDEX idx_report_location     ON incident_report(location_id);
CREATE INDEX idx_victim_report       ON victim(report_id);
CREATE INDEX idx_shelter_location    ON shelter(location_id);
CREATE INDEX idx_member_team         ON team_member(team_id);
CREATE INDEX idx_dispatch_report     ON dispatch(report_id);
CREATE INDEX idx_dispatch_team       ON dispatch(team_id);
CREATE INDEX idx_allocation_resource ON resource_allocation(resource_id);
CREATE INDEX idx_allocation_shelter  ON resource_allocation(shelter_id);
CREATE INDEX idx_allocation_dispatch ON resource_allocation(dispatch_id);
