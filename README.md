# Disaster Management System (DMS)

**Course:** CMPE343 – Database Management Systems and Programming I
**Instructors:** Prof. Dr. Melike Şah Direkoğlu and Behnam Shahriari
**Semester:** Fall 2026–2027

📄 **[Project Report (PDF)](Report.pdf)**

## Project Members

| Name | Student Number | Contribution |
|---|---|---|
| Soufiane Zougrar | 22411716 | ERD design, the 15 SQL queries, cloud database (Supabase), report preparation, and half of the GitHub repository work. |
| Amir Sami | 22320625 | DDL and DML development, and half of the GitHub repository work. |
| Ozioma Claire Ihugba | 22421816 | |
| Mohammed Elamin | 22306950 | Preparation and delivery of the project presentation. |
| Emmanuel Lukungu Mbavu | 22318784 | |

## 1. Overview

The Disaster Management System is a relational database for organizing emergency-response information: disaster events and locations, incident reports, response teams and members, victims, shelters, resources, team dispatches and resource allocations. Its queries help management see which disasters are most severe, how many victims are missing or injured, how much shelter capacity is left, which teams are busy or idle, how quickly teams arrive, and where resources have been sent.

## 2. Database Design

The database has **10 tables** connected by **11 foreign keys**:

| Table | Stores | References |
|---|---|---|
| `location` | City, district, address, GPS coordinates | – |
| `disaster` | Disaster event, type, severity, dates, status | `location` |
| `incident_report` | Reports submitted about a disaster | `disaster`, `location` |
| `response_team` | Rescue, medical, fire and logistics teams | – |
| `team_member` | Members of each team | `response_team` |
| `victim` | Victim details and status | `incident_report` |
| `shelter` | Capacity, occupancy and status | `location` |
| `resource` | Types of emergency resources | – |
| `dispatch` | Team dispatches with dispatch/arrival/completion times | `incident_report`, `response_team` |
| `resource_allocation` | Resources sent to a shelter **or** a dispatch | `resource`, `shelter`, `dispatch` |

Constraints include primary keys, foreign keys, `NOT NULL`, `CHECK` constraints (allowed status values, occupancy ≤ capacity, arrival after dispatch, exactly one allocation target) and `DEFAULT` values (statuses, occupancy, dates).

### ER Diagram

![ER Diagram](ERD/screenshot/ER-diagram.png)

## 3. Repository Structure

```text
Disaster-Management-System/
├── ERD/
│   └── screenshot/ER-diagram.png
├── SQL/
│   ├── schema.sql            DDL: tables, constraints, indexes (SQLite)
│   ├── data.sql              DML: INSERT, UPDATE and DELETE (SQLite)
│   ├── queries/
│   │   ├── queries.sql       The 15 queries (SQLite)
│   │   └── Screenshots/      Result screenshot for each query (1st_query.png … 15th_query.png)
│   └── postgresql/           Same scripts for Supabase / PostgreSQL
│       ├── schema.sql
│       ├── data.sql
│       └── queries.sql
├── Report.pdf
└── README.md
```

## 4. SQL Files

| File | Contents |
|---|---|
| [`SQL/schema.sql`](SQL/schema.sql) | Creates the 10 tables with primary keys, foreign keys, CHECK constraints, default values and indexes. |
| [`SQL/data.sql`](SQL/data.sql) | Inserts 48 sample records, then demonstrates **UPDATE** (adds GPS coordinates, changes a contact number) and **DELETE** (removes a duplicate victim record). |
| [`SQL/queries/queries.sql`](SQL/queries/queries.sql) | 15 queries using INNER/LEFT JOIN, subqueries, GROUP BY, HAVING, ORDER BY, COUNT, SUM, AVG, ROUND, NULLIF, UPPER and julianday. |
| [`SQL/postgresql/`](SQL/postgresql/) | PostgreSQL versions for Supabase. Only differences: no `PRAGMA`, `to_char(now(), …)` date defaults, and Query 13 uses `EXTRACT(EPOCH …)` instead of `julianday`. |

### Queries

| # | Query | Techniques |
|---|---|---|
| 1 | Disasters with their locations | INNER JOIN |
| 2 | Incident reports with disaster and location | Two JOINs |
| 3 | Critical disasters | WHERE, ORDER BY |
| 4 | Number of disasters by type | COUNT, GROUP BY |
| 5 | Number of victims by status | COUNT, GROUP BY |
| 6 | Available places in shelters | Arithmetic, WHERE |
| 7 | Average occupancy and percentage | AVG, ROUND, NULLIF |
| 8 | Dispatches per response team | LEFT JOIN, COUNT |
| 9 | Resources allocated to each shelter | JOINs, SUM, GROUP BY |
| 10 | Disasters with more than two reports | GROUP BY, HAVING |
| 11 | Teams never dispatched | LEFT JOIN, IS NULL |
| 12 | Most recent incident reports | Subquery, MAX |
| 13 | Average response time (minutes) | Date/time function (julianday / EXTRACT) |
| 14 | Team members and roles in uppercase | String function UPPER, JOIN |
| 15 | Shelters above average occupancy | Subquery, AVG |

Screenshots of every result are in [`SQL/queries/Screenshots/`](SQL/queries/Screenshots/).

## 5. How to Run

**SQLite (e.g. DB Browser for SQLite):**
1. Create a new empty database.
2. Run `SQL/schema.sql`, then `SQL/data.sql`.
3. Run the queries in `SQL/queries/queries.sql`.

**Supabase / PostgreSQL:**
1. Open the project's SQL Editor.
2. Run `SQL/postgresql/schema.sql`, then `SQL/postgresql/data.sql`.
3. Run the queries in `SQL/postgresql/queries.sql`.

Both versions return the same results.

## 6. Cloud Database

- **Platform:** Supabase
- **Engine:** PostgreSQL
- **Project:** https://supabase.com/dashboard/project/txnushykwezgcvsbsqju (all group members are invited as collaborators)

## 7. Conclusion

The Disaster Management System shows how a relational design with keys, constraints and well-chosen queries can turn emergency data into information that helps coordinate a disaster response.
