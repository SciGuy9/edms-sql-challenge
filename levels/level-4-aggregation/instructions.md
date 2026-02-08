# Level 4: Data Analysis for the Annual Review

## Narrative

Management needs summary reports for the annual review. How many documents per project? Which department is the most prolific? What is the total budget per installation? You will write analytical queries using aggregation.

## Objective

Use aggregate functions, GROUP BY, HAVING, and subqueries to produce summary reports.

## SQL Concepts

- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY`
- `HAVING` (filtering groups)
- Scalar subqueries
- Correlated subqueries
- `NOT IN` / `NOT EXISTS`

## Worked Example

Count rows per group and filter groups:

```sql
-- How many staff per role, but only roles with more than 3 people?
SELECT role, COUNT(*) AS staff_count
FROM staff_member
GROUP BY role
HAVING COUNT(*) > 3
ORDER BY staff_count DESC;
```

Key points:
- `GROUP BY` collapses rows into groups
- Aggregate functions operate on each group
- `WHERE` filters rows *before* grouping; `HAVING` filters groups *after* aggregation
- You cannot use `WHERE COUNT(*) > 3` — that's what `HAVING` is for

## Tasks

### Task 4.1: Documents per project

Count the number of documents per project. Show project code, project name, and document count, ordered by count descending.

*Expected: 10 rows. Highest count: LHC-DIP-MAINT-2024 with 5 documents.*

### Task 4.2: Staff per department (with filter)

For each department, count the number of staff members. Only show departments with more than 3 staff members.

*Expected: 3 departments (those with 4 staff each).*

### Task 4.3: Total budget of active projects per installation

Calculate the SUM of `budget_chf` for all active projects, grouped by installation. Show installation name and total budget.

*Expected: 3 installations with active projects.*

### Task 4.4: Version count and latest version date per document

For each document, find:
- The number of versions
- The date of the most recent version (`MAX(created_at)`)

Show document number, title, version count, and latest version date. Order by version count descending.

*Expected: 30 rows. Document EDMS-2420001 has the most versions (5).*

### Task 4.5: Total weight of direct children per assembly

For each part that has children, calculate the total weight of its direct children: `SUM(quantity * unit_weight_kg)`. Show the parent part name and total child weight.

*Expected: results for all sub-assemblies and assemblies that have children.*

### Task 4.6: Most prolific document version author

Find the staff member who has authored the most document versions. Show their name and version count.

**Hint:** Use `ORDER BY COUNT(*) DESC LIMIT 1`, or a subquery.

*Expected: A staff member with the highest authored_by count.*

### Task 4.7: Projects with more than 3 documents

Find all projects that have more than 3 documents. Show project code, name, and document count.

*Expected: 2 projects (LHC-DIP-MAINT-2024 with 5, SPS-RF-CAVITY with 4).*

### Task 4.8: Staff not on any project (subquery)

Using a subquery with `NOT IN`, find all staff members who are NOT assigned to any project.

```sql
SELECT first_name || ' ' || last_name AS full_name, email
FROM staff_member
WHERE id NOT IN (SELECT staff_id FROM project_member);
```

Compare this result with the LEFT JOIN approach from Task 3.7.

*Expected: 1 row (same as Task 3.7).*

### Task 4.9: Average file size by format

Calculate the average file size of released document versions, grouped by file format. Order by average size descending.

*Expected: Several formats. CATIA files are the largest on average.*

### Task 4.10: Most recently created document per project (correlated subquery)

For each project, find the most recently created document. Show project name, document title, and creation date.

**Hint:** A correlated subquery references the outer query:
```sql
SELECT p.name, d.title, d.created_at
FROM document d
JOIN project p ON d.project_id = p.id
WHERE d.created_at = (
    SELECT MAX(d2.created_at)
    FROM document d2
    WHERE d2.project_id = d.project_id
);
```

*Expected: 10 rows (one per project).*

## Hints

- `HAVING` comes after `GROUP BY` and filters on aggregate results
- You cannot reference aliases in `HAVING` — repeat the aggregate: `HAVING COUNT(*) > 3`
- In a correlated subquery, the inner query runs once for each row of the outer query
- `NOT IN` with NULLs can produce unexpected results — if the subquery might return NULL, use `NOT EXISTS` instead

## Verification

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-4-aggregation/verify.sql
```
