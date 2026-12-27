# Week 3, Day 13 — Aggregations: COUNT, SUM, AVG, GROUP BY, HAVING

**Date:** 9 Dec 2026
**Focus:** Collapse rows into answers — count rows, total and average sales, split the table into groups with GROUP BY, and filter the groups with HAVING — using the same 18-row sales table from Days 10–12, so every answer can be checked against the Excel and SQL work already done.

## Why aggregations matter

Day 12 could list rows: the 6 Dhaka rows, the 5 biggest sales. But a manager never asks for 18 rows — they ask "how much did each region sell?", "which month was best?", "what is the average sale?". That is aggregation: many rows in, one number out. In Excel this was the PivotTable (Day 5) and SUMIF (Day 4). In SQL it is COUNT, SUM, AVG and friends, and GROUP BY is the PivotTable itself — split the table into groups, calculate one number per group. A business intelligence analyst spends most of their SQL time here: the raw data is rows, the decision is an aggregate.

## Key concepts

### 1. Aggregate functions: many rows in, one value out

`COUNT(*)` counts rows: 18. `SUM(sales)` adds them: 4,250.00 — the same total the Day 11 dashboard and the Day 12 check gave, which is how I know the table loaded correctly. `AVG(sales)` is 236.11, `MIN(sales)` 60 and `MAX(sales)` 640. An aggregate query with no GROUP BY always returns exactly one row, whatever the table size. That is the point: 18 rows of detail become one answer.

### 2. GROUP BY: split first, then calculate

`GROUP BY region` splits the 18 rows into three groups of 6, then calculates per group:

| Region | Rows | Total sales | Average sale |
| --- | --- | --- | --- |
| Dhaka | 6 | 2,370.00 | 395.00 |
| Sylhet | 6 | 1,310.00 | 218.33 |
| Chattogram | 6 | 570.00 | 95.00 |

This is the Day 5 PivotTable in one query. The same pattern answers "best month" (Feb 1,560, Jan 1,420, Mar 1,270) and "which category earns more" (Electronics 2,720, average 302.22; Groceries 1,530, average 170.00). Two grouping columns work too: `GROUP BY region, category` gives six rows — Dhaka Electronics 1,570 is the biggest cell, Chattogram Groceries 220 the smallest. A useful check: the group totals always add back to the grand total (2,370 + 1,310 + 570 = 4,250). If they do not, a row is missing or counted twice.

### 3. HAVING: filter the groups, not the rows

`HAVING SUM(sales) > 1000` keeps only Dhaka (2,370) and Sylhet (1,310) — Chattogram's 570 drops out. HAVING runs after grouping, on the calculated numbers. That is the whole difference from WHERE:

| Clause | Filters | Runs | Example |
| --- | --- | --- | --- |
| `WHERE` | Rows, before grouping | Before GROUP BY | `WHERE category = 'Electronics'` |
| `HAVING` | Groups, after aggregating | After GROUP BY | `HAVING SUM(sales) > 1000` |

WHERE cannot use an aggregate — `WHERE SUM(sales) > 1000` is an error, because at the row stage there is no sum yet. The two combine naturally: Q12 filters to Electronics rows first with WHERE, then groups by region (Dhaka 1,570, Sylhet 800, Chattogram 350).

### 4. COUNT(*) vs COUNT(column) vs COUNT(DISTINCT ...)

`COUNT(*)` counts rows: 18. `COUNT(DISTINCT region)` counts different values: 3 regions, 3 months, 2 categories. DISTINCT answers "how many kinds of X are there?" — the first thing to ask when opening an unfamiliar table, before trusting any total. Note that `COUNT(column)` skips NULLs while `COUNT(*)` does not; with this table there are no NULLs, so both give 18, but on real data the difference is a classic silent error.

### 5. The full clause order

| Clause | Job | Example |
| --- | --- | --- |
| `SELECT` | Which columns / aggregates | `SELECT region, SUM(sales)` |
| `FROM` | Which table | `FROM sales` |
| `WHERE` | Which rows | `WHERE category = 'Electronics'` |
| `GROUP BY` | Split into groups | `GROUP BY region` |
| `HAVING` | Which groups | `HAVING SUM(sales) > 1000` |
| `ORDER BY` | Which order | `ORDER BY total DESC` |
| `LIMIT` | How many | `LIMIT 3` |

The order is fixed. A common first mistake is putting HAVING before GROUP BY, or trying to filter aggregates with WHERE — the database refuses, and the refusal is the lesson.

## Practice (file: day-13-exercise-aggregations.sql)

The file recreates the same `sales` table and 18 rows from Days 10–12, then asks 13 questions. It runs as-is in SQLite (DB Browser for SQLite or `sqlite3`); the same queries work in MySQL and PostgreSQL. Expected answers, checked by running the file:

1. `COUNT(*)` — 18 rows.
2. `SUM(sales)` — 4,250.00, matching Days 11 and 12.
3. `AVG(sales)` — 236.11 (rounded to 2 places; the raw average is 236.111...).
4. `MIN` / `MAX` — smallest single sale 60, biggest 640.
5. Total by region — Dhaka 2,370 (avg 395.00), Sylhet 1,310 (avg 218.33), Chattogram 570 (avg 95.00). Group totals add to 4,250.
6. Total by month — Feb 1,560, Jan 1,420, Mar 1,270. February was the best month.
7. Total by category — Electronics 2,720 (avg 302.22), Groceries 1,530 (avg 170.00).
8. Total by region and category — Dhaka Electronics 1,570, Dhaka Groceries 800; Sylhet Electronics 800, Sylhet Groceries 510; Chattogram Electronics 350, Chattogram Groceries 220.
9. Regions over 1,000 total — Dhaka 2,370, Sylhet 1,310. Chattogram is filtered out by HAVING.
10. Months over 1,400 total — Feb 1,560, Jan 1,420. March (1,270) is filtered out.
11. Categories with average sale above 200 — Electronics only, 302.22. Groceries averages 170.00.
12. Electronics only, by region (WHERE then GROUP BY) — Dhaka 1,570, Sylhet 800, Chattogram 350.
13. `COUNT(DISTINCT ...)` — 3 regions, 3 months, 2 categories.

## What I learned

- An aggregate query turns many rows into one answer, and GROUP BY turns one table into one answer per group — the SQL version of the Day 5 PivotTable, and the question a manager actually asks.
- WHERE filters rows before grouping; HAVING filters groups after aggregating. Mixing them up is an error the database catches, not a silent wrong number.
- Group totals must add back to the grand total (2,370 + 1,310 + 570 = 4,250). That one check catches a missing or double-counted row.
- COUNT(DISTINCT ...) is the quick way to learn a new table: 3 regions, 3 months, 2 categories before any totals are trusted.

## What I will try next

- JOINs (Day 14): combine two tables — for example, a regions table with a target per region — so a query can compare actual sales against target in one step, instead of looking the target up by hand.
