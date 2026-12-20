
# Disaster Management System (DMS)

**Course:** CMPE343 – Database Management Systems and Programming I  
**Semester:** Fall 2026–2027  
**Project:** Disaster Management System Database

## 1. Project Overview

The Disaster Management System (DMS) is a database project designed to organize and manage information related to disasters and emergency response operations.

The system stores information about disaster locations, incident reports, response teams, team members, victims, shelters, available resources, dispatch operations, and resource allocations.

Its purpose is to support the organization and management of emergency response information through a structured relational database.

## 2. Project Objectives

- Manage disaster information and locations.
- Record and track emergency incident reports.
- Manage response teams and their members.
- Maintain victim information and statuses.
- Monitor shelter capacity and occupancy.
- Manage emergency resources and allocations.
- Record team dispatches and response times.
- Retrieve useful information through SQL queries.

## 3. Database Design

The database contains 10 relational tables:

1. LOCATION
2. DISASTER
3. INCIDENT_REPORT
4. RESPONSE_TEAM
5. TEAM_MEMBER
6. VICTIM
7. SHELTER
8. RESOURCE
9. DISPATCH
10. RESOURCE_ALLOCATION

The database uses primary keys, foreign keys, constraints, and indexes to maintain data integrity and establish relationships between tables.

## 4. Technologies Used

- **Database:** SQLite
- **Database management:** DB Browser for SQLite
- **SQL:** DDL, DML, joins, subqueries, aggregate functions, and built-in functions
- **Version control:** Git and GitHub

## 5. Repository Structure

```text
Disaster-Management-System/
│
├── ERD/
│   ├── screenshot/
│   │   └── ER-diagram.png
│   └── README.md
│
├── SQL/
│   ├── schema.sql
│   ├── data.sql
│   ├── README.md
│   └── queries/
│       ├── queries.sql
│       ├── README.md
│       └── Screenshots/
│           ├── 1st_query.png
│           ├── 2nd_query.png
│           └── ...
│
├── README.md
└── Report.pdf
```

## 6. SQL Files

| File | Description |
|---|---|
| `schema.sql` | Creates the database tables, relationships, constraints, and indexes. |
| `data.sql` | Inserts sample records into the database tables. |
| `queries.sql` | Contains the 15 SQL queries developed for the project. |

The query screenshots are provided in the `SQL/queries/Screenshots/` directory.

## 7. How to Run the Database

1. Install DB Browser for SQLite.
2. Create a new SQLite database.
3. Open the Execute SQL tab.
4. Execute the contents of `SQL/schema.sql`.
5. Execute the contents of `SQL/data.sql`.
6. Execute the queries in `SQL/queries/queries.sql`.
7. Browse the database tables and inspect the query results.

**Note:** This repository currently contains the SQLite implementation. The assignment's cloud-hosting requirement must be addressed separately through an approved cloud database platform or instructor approval.

## 8. Project Members

| Name | Student Number | Contribution |
|---|---|---|
| Soufiane Zougrar | 22411716 | ERD design, 15 SQL queries, report preparation, and half of the GitHub repository work,created and maintained the cloud database. |
| Amir Sami | 22320625 | DDL and DML development, and half of the GitHub repository work. |
| Ozioma Claire Ihugba | 22421816 | |
| Mohammed Elamin | 22306950 | Preparation and delivery of the project presentation. |
| Emmanuel Lukungu Mbavu | 22318784 | |

## 9. Project Documentation

The complete project report is available here:

**[Disaster Management System – Project Report](Report.pdf)**

The report includes the database design, ER diagram, SQL implementation, query explanations, screenshots, and project results.

## 10. Conclusion

The Disaster Management System demonstrates the use of relational database concepts to organize emergency management information.

Through its relational structure, SQL operations, constraints, and queries, the project provides a practical example of how database systems can support disaster response coordination and information management.

## Cloud Database

Platform: Supabase
Database Engine: PostgreSQL

Supabase Project:
https://supabase.com/dashboard/project/txnushykwezgcvsbsqju

The database contains 10 tables and 48 sample records.
All 15 SQL queries were tested successfully.
