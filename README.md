# SQL Analytics Portfolio

A collection of 30+ SQL scripts spanning database design, data manipulation, analytical queries, and business intelligence — built across multiple semesters of data analytics coursework and self-practice.

## What's Included

### Database Design & DDL
- `HRCreateTable.sql` — Full HR schema creation (employees, departments, jobs, locations)
- `HRDataInsert.sql` — 20KB of INSERT statements populating the HR database
- `create tables_final exam.sql` — Final exam schema: orders, order details, customers

### Analytical Queries
- `RFM-Demo.sql` — RFM (Recency, Frequency, Monetary) customer segmentation in pure SQL
- `rfm_cs.sql` — Compact RFM scoring query
- `Top10_nearest_zipcode.sql` — Geospatial-style ZIP code proximity analysis
- `Scatterplot.sql` — Data prep query for scatter visualisation
- `Chapter8.sql` — Window functions and advanced analytics

### Joins & Relationships
- `Lecture1_Joins.sql` — INNER, LEFT, RIGHT, FULL OUTER JOIN examples
- `Lecture1.sql` — Basic SELECT, WHERE, GROUP BY, ORDER BY
- `ReviewQuestions.sql` — Comprehensive review: subqueries, aggregations, CTEs

### Real Exam / Graded Work
- `Order table -final exam.sql` (127KB) — Complete order management system
- `Order_detail table -final exam.sql` (63KB) — Order line items with pricing logic
- `OthersTale_dump final exam.sql` (31KB) — Full database dump for final exam scenario
- `LoadSQLServer.sql` (25KB) — SQL Server bulk data loading script

### SQL Server Assignments (from `SQL_Server/` folder)
- `SQLQuery_1st_assignment.sql` — First graded assignment
- `assignment_lab3.sql` — Lab 3 queries
- `Lab5_Sql_Test.sql` — Lab 5 test queries
- `Lab6.sql` — Lab 6 advanced queries
- `Assignment 5.sql` — Assignment 5 submission

### Practice & Functions
- `Week 5 - functions practice.sql` — SQL functions: CASE, COALESCE, string functions
- `Week#4SQLQuery.sql` — Week 4 practice queries

## Tech Stack
`SQL Server (T-SQL)` · `SQLite` · `Standard SQL`

## How to Use
- Import `.sql` files into SQL Server Management Studio (SSMS) or any SQL client
- Scripts prefixed with `HR` use the classic HR training database
- `Order*` and `OthersTale*` scripts are self-contained with CREATE + INSERT statements

## Skills Demonstrated
- Database design (normalisation, primary/foreign keys)
- Complex JOINs across multiple tables
- Aggregation, GROUP BY, HAVING
- Window functions (ROW_NUMBER, RANK, LAG/LEAD)
- Subqueries and CTEs
- RFM business analytics in SQL
- Bulk data loading and schema management
