-- Week 3, Day 13 — Aggregations: COUNT, SUM, AVG, GROUP BY, HAVING
-- Exercise file for day-13-aggregations-count-sum-avg-group-by-having.md
-- Same 18-row sales table as Days 10–12 (3 regions x 3 months x 2 categories),
-- so every answer can be checked against the Excel and SQL work already done.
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

-- 2. Load the data (same figures as Days 10–12) ------------------------------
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

-- Q1. How many rows are in the table?
SELECT COUNT(*) AS row_count FROM sales;

-- Q2. Total sales across all 18 rows — the Day 11 / Day 12 check.
SELECT SUM(sales) AS total_sales FROM sales;

-- Q3. Average value of a single sale.
SELECT ROUND(AVG(sales), 2) AS avg_sale FROM sales;

-- Q4. Smallest and biggest single sale.
SELECT MIN(sales) AS smallest_sale, MAX(sales) AS biggest_sale FROM sales;

-- Q5. Total, row count and average sales by region — the SQL PivotTable.
SELECT region, COUNT(*) AS rows, SUM(sales) AS total, ROUND(AVG(sales), 2) AS average
FROM sales
GROUP BY region
ORDER BY total DESC;

-- Q6. Total sales by month — which month was best?
SELECT month, SUM(sales) AS total
FROM sales
GROUP BY month
ORDER BY total DESC;

-- Q7. Total and average sales by category.
SELECT category, SUM(sales) AS total, ROUND(AVG(sales), 2) AS average
FROM sales
GROUP BY category;

-- Q8. Total sales by region AND category — two grouping columns.
SELECT region, category, SUM(sales) AS total
FROM sales
GROUP BY region, category
ORDER BY region ASC, total DESC;

-- Q9. HAVING: only the regions whose total sales are over 1,000.
SELECT region, SUM(sales) AS total
FROM sales
GROUP BY region
HAVING SUM(sales) > 1000
ORDER BY total DESC;

-- Q10. HAVING: only the months whose total sales are over 1,400.
SELECT month, SUM(sales) AS total
FROM sales
GROUP BY month
HAVING SUM(sales) > 1400
ORDER BY total DESC;

-- Q11. HAVING: only the categories whose average sale is above 200.
SELECT category, ROUND(AVG(sales), 2) AS average
FROM sales
GROUP BY category
HAVING AVG(sales) > 200;

-- Q12. WHERE before GROUP BY: Electronics only, totalled by region.
SELECT region, SUM(sales) AS electronics_total
FROM sales
WHERE category = 'Electronics'
GROUP BY region
ORDER BY electronics_total DESC;

-- Q13. How many different regions, months and categories are there?
SELECT COUNT(DISTINCT region) AS regions,
       COUNT(DISTINCT month) AS months,
       COUNT(DISTINCT category) AS categories
FROM sales;
