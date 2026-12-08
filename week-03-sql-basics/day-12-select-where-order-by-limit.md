# Week 3, Day 12 — SQL Basics: SELECT, WHERE, ORDER BY, LIMIT

**Date:** 25 Nov 2026
**Focus:** The first four SQL keywords — read a table with SELECT, filter rows with WHERE, sort with ORDER BY, and cap the result with LIMIT — using the same 18-row sales table from Days 10–11, so every answer can be checked against the Excel work already done.

## Why SQL matters

Excel answered the same questions with filters and PivotTables, and that still works. SQL matters because the data will not always live in a spreadsheet. A business intelligence analyst pulls data from a database — a sales system, a CRM, a marketing platform — and the first thing they do is ask it a question in SQL. SELECT, WHERE, ORDER BY and LIMIT are that first question: which rows, in which order, how many. Everything in Week 3 builds on these four keywords, and the Week 5 Python work will read the same kind of tables. Learning them on data I already know means a wrong answer is visible immediately, instead of hiding inside a new dataset.

## Key concepts

### 1. SELECT: choose the columns, not the whole table

`SELECT * FROM sales;` returns all four columns of all 18 rows. `SELECT region, month, sales FROM sales;` returns the same 18 rows but only three columns. Picking columns is a habit, not a shortcut: a real table can have 40 columns, and a report that only needs three should not drag the other 37 along. `*` is for exploring; named columns are for answering.

### 2. WHERE: filter rows before anything else

`WHERE region = 'Dhaka'` keeps 6 of the 18 rows — the Dhaka rows only. WHERE tests each row and keeps the ones that pass. The test can combine conditions: `WHERE category = 'Electronics' AND month = 'Feb'` keeps 3 rows (Dhaka 640, Sylhet 230, Chattogram 150). `AND` means both must be true; `OR` means either. `<>` means "not equal to", so `WHERE region <> 'Chattogram'` keeps the 12 Dhaka and Sylhet rows. Text values go in single quotes; numbers do not (`sales >= 300`, not `'300'`).

### 3. ORDER BY: sort the answer, don't trust the storage order

Rows come back in no guaranteed order unless ORDER BY says so. `ORDER BY sales DESC` puts the biggest sale first (640, Dhaka Feb Electronics); `ASC` puts the smallest first (60, Chattogram Mar Groceries). Sorting can use more than one column: `ORDER BY region ASC, sales DESC` sorts regions A–Z, and inside each region puts the biggest sale first. The order in the table file means nothing — the query decides the order of the answer.

### 4. LIMIT: take only the top N

`LIMIT 5` after `ORDER BY sales DESC` returns the 5 biggest single sales: 640, 520, 410, 310, and then a 300. There are two rows at 300 (Dhaka Jan Groceries and Dhaka Feb Groceries), so which one appears fifth is not guaranteed — a useful warning that LIMIT on tied values is not a promise. LIMIT without ORDER BY is nearly meaningless: it returns any 5 rows, not the "top" 5. Sorting first, then limiting, is the pattern — top 5, bottom 3, first 10.

### 5. The shape of a query

Every query in this note follows the same order:

| Clause | Job | Example |
| --- | --- | --- |
| `SELECT` | Which columns | `SELECT region, sales` |
| `FROM` | Which table | `FROM sales` |
| `WHERE` | Which rows | `WHERE region = 'Dhaka'` |
| `ORDER BY` | Which order | `ORDER BY sales DESC` |
| `LIMIT` | How many | `LIMIT 5` |

The order of the clauses is fixed — WHERE always comes before ORDER BY, and LIMIT always comes last. Getting that order wrong is the most common first-week error, and the database will say so immediately, which is a better teacher than a silent wrong answer in Excel.

## Practice (file: day-12-exercise-select-where-order-by.sql)

The file creates a `sales` table and loads the 18 rows from Days 10–11, then asks 10 questions. It runs as-is in SQLite (DB Browser for SQLite or `sqlite3`); the same queries work in MySQL and PostgreSQL. Expected answers, checked by running the file:

1. `SELECT * FROM sales;` — 18 rows, total sales 4,250.00. If the count or total is different, the load is wrong — fix the data before trusting any later answer.
2. `SELECT region, month, sales FROM sales;` — 18 rows, 3 columns.
3. `WHERE region = 'Dhaka'` — 6 rows (Dhaka Jan–Mar, both categories).
4. `WHERE category = 'Electronics' AND month = 'Feb'` — 3 rows: Dhaka 640, Sylhet 230, Chattogram 150.
5. `WHERE sales >= 300` — 6 rows: 640, 520, 410, 310, 300, 300.
6. `WHERE region <> 'Chattogram'` — 12 rows (Dhaka + Sylhet).
7. Top 5 single sales — 640, 520, 410, 310, then one of the two 300s (see the tie warning above).
8. Bottom 3 single sales — 60, 70, then one of the two 90s (Chattogram Feb Groceries 90 and Chattogram Mar Electronics 90 tie).
9. March rows ordered by region, then sales — Chattogram 90, 60; Dhaka 410, 200; Sylhet 310, 200.
10. Dhaka in February, biggest first — 640 Electronics, 300 Groceries, totalling 940, exactly the Day 11 check. If this does not come out at 940, the table does not match the Excel file and something was typed wrong.

## What I learned

- SELECT, WHERE, ORDER BY and LIMIT answer the same questions the Excel filters and pivots answered, but the question is written down as text — so it can be saved, re-run, and checked by someone else.
- WHERE filters rows before sorting or limiting; LIMIT without ORDER BY returns an arbitrary handful, not a "top" list.
- Tied values make LIMIT fuzzy: with two rows at 300, the fifth-biggest sale is not a fixed row. If a tie must be broken, add a second sort column.
- Because the table is the Days 10–11 data, every answer has a known check — total 4,250.00, Dhaka Feb 940 — and a mismatch would mean a typing error, not a mystery.

## What I will try next

- Aggregations (Day 13): COUNT, SUM, AVG and GROUP BY, to answer "total sales by region" and "best month" in one query instead of reading 18 rows — the SQL version of the Day 5 PivotTable.
