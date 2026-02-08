# Level 3: Beam Commissioning — First Queries

## Narrative

The machine is filled with data. Now the operators need to inspect, search, and cross-reference the engineering data. You will write increasingly complex read queries.

## Objective

Master SELECT with filtering, sorting, aliasing, and JOINs across multiple tables.

## SQL Concepts

- `SELECT`, `WHERE`, `AND`/`OR`, `ORDER BY`, `LIMIT`
- `LIKE` for pattern matching
- Column aliases (`AS`)
- `INNER JOIN`, `LEFT JOIN`
- Self-JOIN
- Multi-table JOINs

## Worked Example

Join two tables with aliases:

```sql
-- Find all projects and which installation they belong to
SELECT p.code AS project_code,
       p.name AS project_name,
       i.name AS installation_name
FROM project p
INNER JOIN installation i ON p.installation_id = i.id
ORDER BY i.name, p.code;
```

Key points:
- `p` and `i` are table aliases for readability
- `INNER JOIN` only returns rows where the join condition matches
- `ORDER BY` can reference multiple columns

## Tasks

### Task 3.1: Operational installations by age

List all operational installations, ordered by commissioning year ascending.
Show: code, name, commissioning_year.

*Expected: 4 rows. First row: PS (1959).*

### Task 3.2: Staff in a specific department

Find all staff members in the 'TE-MSC' department. Show their full name (first_name || ' ' || last_name), email, and role.

*Expected: 4 rows.*

### Task 3.3: Active projects with installation name

List all projects with status 'active', showing the project code, project name, installation name, and budget. Order by budget descending.

*Expected: 4 rows. Highest budget: FCC Prototype Magnet Development.*

### Task 3.4: Documents with their creators

For each document, show the document number, title, doc_type, and the full name of the person who created it. Order by document number.

*Expected: 30 rows.*

### Task 3.5: Document versions in review

List all document versions currently 'in_review', showing:
- Document title
- Version number
- Author's full name

This requires a three-table JOIN: `document_version` -> `document` -> `staff_member`.

*Expected: 5 rows.*

### Task 3.6: Children of a top-level assembly (self-JOIN)

Find all parts that are direct children of 'LHC Main Dipole Assembly'. Show the child part number, name, part_type, and quantity.

**Hint:** This is a self-JOIN on the `part` table:
```sql
SELECT child.part_number, child.name, child.part_type, child.quantity
FROM part child
JOIN part parent ON child.parent_part_id = parent.id
WHERE parent.name = 'LHC Main Dipole Assembly';
```

*Expected: 4 rows (the 4 sub-assemblies).*

### Task 3.7: Staff without project assignments (LEFT JOIN)

List ALL staff members with their project assignments. Staff with no projects should appear with NULLs. Then identify who has no project assignment.

**Part A:** Show staff full name, project code, and role_in_project. Use LEFT JOIN from `staff_member` through `project_member` to `project`.

**Part B:** Filter to only show staff with no project assignments using `WHERE pm.id IS NULL`.

*Expected (Part B): 1 row (staff member with id 9, Klaus Schmidt).*

### Task 3.8: Parts without documentation (LEFT JOIN ... IS NULL)

Find all parts that do NOT have any linked documents in `part_document`. Show the part number and name.

*Expected: 23 rows (many components don't have direct document links).*

### Task 3.9: CAD models with part and latest version info

List CAD models showing: part name, model name, CAD tool, and the highest version number for each model. Requires joining `cad_model` to `part` and `cad_model_version`.

**Hint:** You can use a subquery or join to `cad_model_version` and filter for the max version. A simpler approach for now: just join all three tables, you'll learn to pick the max in Level 4.

*Expected: 15 rows (one per CAD model) if you pick only the latest version, or 30 rows if you list all versions.*

### Task 3.10: Restricted and sensitive documents

Find all documents with visibility 'restricted' or 'sensitive'. Show the document title, visibility, project name, and installation name. Order by visibility, then document title.

This requires a multi-table JOIN: `document` -> `project` -> `installation`.

*Expected: 5 rows (3 restricted + 2 sensitive).*

## Hints

- Use `||` for string concatenation in PostgreSQL: `first_name || ' ' || last_name`
- Use table aliases for all multi-table queries: `FROM part p JOIN part parent ON ...`
- `LEFT JOIN` keeps all rows from the left table even when there's no match on the right
- The pattern `LEFT JOIN ... WHERE right_table.id IS NULL` finds rows with no match

## Verification

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-3-queries/verify.sql
```
