# Level 6: Performance Metrics for the Technical Board

## Narrative

The Technical Coordination Board needs ranked reports, running totals, and comparisons. Who are the top contributors? How does each department compare? What is the trend in document production over time?

## Objective

Use window functions to rank, compare, and compute running aggregates without collapsing rows.

## SQL Concepts

- `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`
- `NTILE()`
- `LAG()`, `LEAD()`
- Aggregate window functions: `SUM()`, `AVG()`, `COUNT()` with `OVER()`
- `PARTITION BY` vs `GROUP BY`
- `ORDER BY` within `OVER()`
- `date_trunc()`

## Key Difference: Window Functions vs GROUP BY

`GROUP BY` collapses rows into one row per group. Window functions compute a value for each row based on a "window" of related rows, but keep all original rows.

```sql
-- GROUP BY: one row per department
SELECT department_id, COUNT(*) FROM staff_member GROUP BY department_id;

-- Window function: every row kept, with count added
SELECT first_name, last_name, department_id,
       COUNT(*) OVER (PARTITION BY department_id) AS dept_count
FROM staff_member;
```

## Worked Example

```sql
-- Rank projects by budget within each installation
SELECT p.code,
       i.name AS installation,
       p.budget_chf,
       RANK() OVER (
           PARTITION BY p.installation_id
           ORDER BY p.budget_chf DESC
       ) AS budget_rank
FROM project p
JOIN installation i ON i.id = p.installation_id;
```

## Tasks

### Task 6.1: Rank staff by authored versions within department

For each staff member, count how many document versions they authored. Then rank them within their department using `RANK()`.

Show: department code, staff full name, version count, rank within department.

**Hint:** First create a CTE with the counts, then apply the window function:
```sql
WITH author_counts AS (
    SELECT s.id, s.department_id, s.first_name, s.last_name,
           COUNT(dv.id) AS version_count
    FROM staff_member s
    LEFT JOIN document_version dv ON dv.authored_by = s.id
    GROUP BY s.id
)
SELECT d.code, ac.first_name || ' ' || ac.last_name AS name,
       ac.version_count,
       RANK() OVER (PARTITION BY ac.department_id ORDER BY ac.version_count DESC) AS dept_rank
FROM author_counts ac
JOIN department d ON d.id = ac.department_id
ORDER BY d.code, dept_rank;
```

### Task 6.2: Document creation order within each project

For each project, assign a row number to its documents ordered by creation date. Show project code, document title, creation date, and the row number.

Use: `ROW_NUMBER() OVER (PARTITION BY d.project_id ORDER BY d.created_at)`

### Task 6.3: Running total of project budgets

Calculate a running total of budgets across all active projects, ordered by start date.

Show: project code, name, start date, budget, running total.

```sql
SELECT code, name, start_date, budget_chf,
       SUM(budget_chf) OVER (ORDER BY start_date) AS running_total
FROM project
WHERE status = 'active'
ORDER BY start_date;
```

### Task 6.4: File size change between document versions (LAG)

For each document version, show the file size and the previous version's file size using `LAG()`. Calculate the size difference.

Show: document number, version number, file size, previous version size, size change.

```sql
SELECT d.document_number,
       dv.version_number,
       dv.file_size_bytes,
       LAG(dv.file_size_bytes) OVER (
           PARTITION BY dv.document_id ORDER BY dv.version_number
       ) AS prev_size,
       dv.file_size_bytes - LAG(dv.file_size_bytes) OVER (
           PARTITION BY dv.document_id ORDER BY dv.version_number
       ) AS size_change
FROM document_version dv
JOIN document d ON d.id = dv.document_id
ORDER BY d.document_number, dv.version_number;
```

*For version 1 of each document, prev_size and size_change will be NULL.*

### Task 6.5: Top 3 staff per department by project count

Find the top 3 staff members per department, ranked by the number of projects they're assigned to. Use `DENSE_RANK()` and filter with a CTE.

**Hint:** You cannot use window functions in WHERE. Wrap in a CTE first:
```sql
WITH ranked AS (
    SELECT ..., DENSE_RANK() OVER (...) AS project_rank
    FROM ...
)
SELECT * FROM ranked WHERE project_rank <= 3;
```

### Task 6.6: Budget as percentage of installation total

For each project, calculate what percentage of its installation's total budget it represents.

```sql
SELECT p.code,
       i.name AS installation,
       p.budget_chf,
       SUM(p.budget_chf) OVER (PARTITION BY p.installation_id) AS installation_total,
       ROUND(100.0 * p.budget_chf /
           SUM(p.budget_chf) OVER (PARTITION BY p.installation_id), 1
       ) AS pct_of_installation
FROM project p
JOIN installation i ON i.id = p.installation_id
ORDER BY i.name, p.budget_chf DESC;
```

### Task 6.7: Monthly document version production with cumulative total

For each month, count the number of document versions created. Then show the cumulative total over time.

**Hint:** Use `date_trunc('month', created_at)` to group by month, then a window function for the cumulative sum:

```sql
WITH monthly AS (
    SELECT date_trunc('month', created_at) AS month,
           COUNT(*) AS versions_created
    FROM document_version
    GROUP BY date_trunc('month', created_at)
)
SELECT month,
       versions_created,
       SUM(versions_created) OVER (ORDER BY month) AS cumulative_total
FROM monthly
ORDER BY month;
```

### Task 6.8: Part weight quartiles

Use `NTILE(4)` to divide all parts (that have a weight) into 4 weight quartiles. Show part name, weight, and quartile number.

*Quartile 1 = lightest 25%, quartile 4 = heaviest 25%.*

## Hints

- Window functions do NOT collapse rows — every input row produces one output row
- `PARTITION BY` divides rows into groups for the window function (like GROUP BY but without collapsing)
- `ORDER BY` within `OVER()` defines the ordering for ranking and cumulative functions
- You CANNOT use window functions in `WHERE` — use a CTE or subquery and filter in the outer query
- `LAG(column, 1)` returns the previous row's value; `LEAD(column, 1)` returns the next row's value
- `NTILE(n)` divides the result set into n roughly equal groups

## Verification

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-6-window/verify.sql
```
