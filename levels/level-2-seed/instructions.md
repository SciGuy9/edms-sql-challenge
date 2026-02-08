# Level 2: First Particles in the Machine

## Narrative

An empty database is like an accelerator with no beam. Time to fill the tables with realistic data representing the lab's infrastructure, staff, projects, parts, and documents.

## Objective

Write INSERT statements for all 11 tables, respecting foreign key constraints and insertion order. By the end of this level, the database should contain enough data to write meaningful queries in subsequent levels.

## SQL Concepts

- `INSERT INTO ... VALUES`
- Multi-row INSERT syntax
- `INSERT ... RETURNING` to see generated IDs
- Respecting FK ordering (parent tables before child tables)
- NULL handling

## Worked Example

Insert multiple rows at once and see the generated IDs:

```sql
INSERT INTO department (code, name, group_leader)
VALUES
    ('BE-RF', 'Beams - Radio Frequency', 'Dr. Elena Shaposhnikova'),
    ('TE-MSC', 'Technology - Magnets, Superconductors, Cryostats', 'Dr. Luca Bottura')
RETURNING id, code;
```

This returns:

```
 id | code
----+--------
  1 | BE-RF
  2 | TE-MSC
```

You can then use these IDs when inserting staff members.

## Tasks

### Task 2.1: Insert installations

Insert 5 installations:

| code | name | commissioning_year | status |
|------|------|--------------------|--------|
| LHC | Large Hadron Collider | 2008 | operational |
| SPS | Super Proton Synchrotron | 1976 | operational |
| LINAC4 | Linear Accelerator 4 | 2020 | operational |
| FCC | Future Circular Collider | NULL | construction |
| PS | Proton Synchrotron | 1959 | operational |

### Task 2.2: Insert departments

Insert 6 departments:

| code | name |
|------|------|
| BE-RF | Beams - Radio Frequency |
| TE-MSC | Technology - Magnets, Superconductors, Cryostats |
| EN-ACE | Engineering - Accelerator Engineering |
| EN-MME | Engineering - Mechanical and Materials Engineering |
| IT-CDA | Information Technology - Controls, Data, Analytics |
| SY-ABT | Accelerators and Beam Transfer |

### Task 2.3: Insert staff members

Insert 20 staff members across departments with various roles. Use realistic names and employee numbers. Each should have:
- A unique employee number (e.g., "EMP-001")
- A unique email (e.g., "first.last@lab.org")
- A department assignment
- A role ('engineer', 'physicist', 'technician', 'designer', or 'manager')
- A hire date

### Task 2.4: Insert projects

Insert 10 projects distributed across installations with varied statuses and budgets (between 500,000 and 50,000,000 CHF).

### Task 2.5: Assign staff to projects

Insert at least 30 `project_member` rows. Some staff should be on multiple projects. Each assignment has a role: 'lead', 'engineer', 'reviewer', or 'designer'.

### Task 2.6: Insert documents

Insert 30 documents of various types ('specification', 'drawing', 'report', 'ecr', 'manual', 'test_report') across different projects.

### Task 2.7: Insert document versions

Insert 60 document versions across the 30 documents:
- Some documents have just 1 version
- Some have 2-3 versions
- A few have up to 5 versions
- Use a mix of statuses: 'in_work', 'in_review', 'approved', 'released', 'obsolete'

### Task 2.8: Build the Bill of Materials

Insert at least 40 parts forming a 3-level hierarchy:
- 3 top-level assemblies (parent_part_id IS NULL), one per installation
- Each top-level assembly has 3-5 sub-assemblies
- Each sub-assembly has 2-5 components
- Assign realistic part numbers, weights, and materials

**Tip:** Insert top-level parts first, note their IDs, then insert sub-assemblies referencing those IDs, then components.

### Task 2.9: Link parts to documents

Insert at least 20 rows into `part_document`, linking parts to their specifications, drawings, and test reports.

### Task 2.10: Insert CAD models and versions

Insert 15 CAD models linked to parts, then 30 CAD model versions across those models.

## Hints

- Insert tables in order: `installation` -> `department` -> `staff_member` -> `project` -> `project_member` -> `document` -> `document_version` -> `part` -> `part_document` -> `cad_model` -> `cad_model_version`
- Use `RETURNING id` to confirm auto-generated IDs
- For the BOM: insert top-level assemblies first, use their IDs for sub-assemblies, then use sub-assembly IDs for components
- You can use the seed.sql reference after attempting your own inserts

## Verification

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-2-seed/verify.sql
```
