-- Week 3, Day 12 — SQL Basics: SELECT, WHERE, ORDER BY, LIMIT
-- Exercise file for day-12-select-where-order-by-limit.md
-- Same 18-row sales table as Days 10–11 (3 regions x 3 months x 2 categories),
-- so every answer can be checked against the Excel work already done.
-- Runs in SQLite (DB Browser for SQLite, sqlite3) and, with tiny changes,
-- in MySQL / PostgreSQL. No setup beyond this file.

-- 1. Create the table ---------------------------------------------------------
DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    region   TEXT    NOT NULL,
    month    TEXT    NOT NULL,   -- Jan, Feb, Mar
    category TEXT    NOT NULL,   -- Electronics, Groceries
    sales    REAL    NOT NULL
);

-- 2. Load the data (same figures as Day 10 / Day 11) -------------------------
INSERT INTO sales (region, month, category, sales) VALUES
('Dhaka',      'Jan', 'Electronics', 520),
('Dhaka',      'Jan', 'Groceries',   300),
('Dhaka',      'Feb', 'Electronics', 640),
('Dhaka',      'Feb', 'Groceries',   300),
('Dhaka',      'Mar', 'Electronics', 410),
('Dhaka',      'Mar', 'Groceries',   200),
('Sylhet',     'Jan', 'Electronics', 260),
('Sylhet',     'Jan', 'Groceries',   160),
('Sylhet',     'Feb', 'Electronics', 230),
('Sylhet',     'Feb', 'Groceries',   150),
('Sylhet',     'Mar', 'Electronics', 310),
('Sylhet',     'Mar', 'Groceries',   200),
('Chattogram', 'Jan', 'Electronics', 110),
('Chattogram', 'Jan', 'Groceries',    70),
('Chattogram', 'Feb', 'Electronics', 150),
('Chattogram', 'Feb', 'Groceries',    90),
('Chattogram', 'Mar', 'Electronics',  90),
('Chattogram', 'Mar', 'Groceries',    60);

-- 3. Practice queries ---------------------------------------------------------
-- Run each one and compare with the expected answer in the note.

-- Q1. All 18 rows, as stored.
SELECT * FROM sales;

-- Q2. Only the columns a report needs: region, month, sales.
SELECT region, month, sales FROM sales;

-- Q3. Dhaka only — the region carrying sales.
SELECT * FROM sales WHERE region = 'Dhaka';

-- Q4. Electronics only, in February.
SELECT * FROM sales WHERE category = 'Electronics' AND month = 'Feb';

-- Q5. Big rows only: single sales of 300 or more.
SELECT region, month, category, sales
FROM sales
WHERE sales >= 300;

-- Q6. Everything except Chattogram.
SELECT * FROM sales WHERE region <> 'Chattogram';

-- Q7. The 5 biggest single sales, biggest first.
SELECT region, month, category, sales
FROM sales
ORDER BY sales DESC
LIMIT 5;

-- Q8. The 3 smallest single sales, smallest first.
SELECT region, month, category, sales
FROM sales
ORDER BY sales ASC
LIMIT 3;

-- Q9. March rows, ordered by region (A–Z) then sales (biggest first).
SELECT * FROM sales
WHERE month = 'Mar'
ORDER BY region ASC, sales DESC;

-- Q10. Dhaka's February rows, biggest first — the check against Day 11
-- (Day 11 said Feb Dhaka = 940: 640 Electronics + 300 Groceries).
SELECT * FROM sales
WHERE region = 'Dhaka' AND month = 'Feb'
ORDER BY sales DESC;
