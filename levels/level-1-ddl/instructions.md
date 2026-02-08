# Level 1: Building the Accelerator Blueprint

## Narrative

Before any beam circulates, the tunnel must be dug. Before any data is queried, the schema must be created. You will define the relational backbone of the Engineering Data Management System (EDMS).

## Objective

Create all 11 tables with correct data types, primary keys, foreign keys, NOT NULL constraints, DEFAULT values, UNIQUE constraints, and CHECK constraints.

## SQL Concepts

- `CREATE TABLE`
- Data types: SERIAL, VARCHAR, TEXT, INTEGER, NUMERIC, BIGINT, DATE, TIMESTAMP
- `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT`
- `CHECK` constraints
- Self-referential foreign keys

## Important: Creation Order

Tables must be created in dependency order. You cannot reference a table that does not yet exist. For example, `staff_member` references `department`, so `department` must be created first.

A valid creation order:

1. `installation` (no dependencies)
2. `department` (no dependencies)
3. `staff_member` (depends on `department`)
4. `project` (depends on `installation`)
5. `project_member` (depends on `project`, `staff_member`)
6. `document` (depends on `project`, `staff_member`)
7. `document_version` (depends on `document`, `staff_member`)
8. `part` (depends on `installation`, self-referential)
9. `part_document` (depends on `part`, `document`)
10. `cad_model` (depends on `part`, `staff_member`)
11. `cad_model_version` (depends on `cad_model`)

## Worked Example

Here is how you would create a simple table with a foreign key and a CHECK constraint:

```sql
CREATE TABLE vehicle (
    id SERIAL PRIMARY KEY,
    license_plate VARCHAR(20) UNIQUE NOT NULL,
    make VARCHAR(100) NOT NULL,
    year INTEGER,
    status VARCHAR(20) DEFAULT 'active'
        CHECK (status IN ('active', 'retired', 'maintenance')),
    garage_id INTEGER REFERENCES garage(id)
);
```

Key points:
- `SERIAL` auto-generates incrementing integers
- `REFERENCES garage(id)` creates a foreign key
- `CHECK (status IN (...))` restricts allowed values
- `DEFAULT 'active'` sets a value when none is provided

## Tasks

Refer to [schema/domain-model.md](../../schema/domain-model.md) for the full column definitions.

### Task 1.1: Create `installation`

Create the `installation` table with:
- Auto-incrementing primary key
- `code` as UNIQUE NOT NULL (e.g., "LHC")
- `status` with a CHECK constraint: must be one of 'operational', 'construction', 'decommissioned'

### Task 1.2: Create `department`

Create the `department` table with:
- Auto-incrementing primary key
- `code` as UNIQUE NOT NULL

### Task 1.3: Create `staff_member`

Create the `staff_member` table with:
- `employee_number` and `email` both UNIQUE NOT NULL
- `department_id` as a foreign key referencing `department(id)`

### Task 1.4: Create `project`

Create the `project` table with:
- `installation_id` as a foreign key referencing `installation(id)`
- A CHECK constraint: `end_date IS NULL OR end_date > start_date`
- A CHECK constraint on `status`: must be one of 'planning', 'active', 'completed', 'cancelled'

### Task 1.5: Create `project_member`

Create the `project_member` table with:
- Foreign keys to both `project` and `staff_member`
- A UNIQUE constraint on `(project_id, staff_id)` — a person can only be assigned once per project

### Task 1.6: Create `document`

Create the `document` table with:
- Foreign keys to `project` and `staff_member` (created_by)
- `created_at` defaulting to `NOW()`
- `visibility` defaulting to `'internal'`

### Task 1.7: Create `document_version`

Create the `document_version` table with:
- Foreign keys to `document` and `staff_member` (authored_by, reviewed_by)
- `reviewed_by` is nullable (not all versions have been reviewed)
- A UNIQUE constraint on `(document_id, version_number)`
- `created_at` defaulting to `NOW()`

### Task 1.8: Create `part` (self-referential)

Create the `part` table with:
- `parent_part_id` as a foreign key referencing `part(id)` — this is a self-referential FK
- `parent_part_id` is nullable: NULL means this is a top-level assembly
- `installation_id` as a foreign key referencing `installation(id)`
- `quantity` defaulting to 1

### Task 1.9: Create `part_document`

Create the `part_document` junction table with:
- A composite primary key: `PRIMARY KEY (part_id, document_id)`
- Foreign keys to both `part` and `document`

### Task 1.10: Create `cad_model` and `cad_model_version`

Create both tables:
- `cad_model` with foreign keys to `part` and `staff_member`
- `cad_model_version` with a foreign key to `cad_model` and a UNIQUE on `(cad_model_id, version_number)`

## Hints

- Use `SERIAL` for auto-incrementing primary keys (or `GENERATED ALWAYS AS IDENTITY` if you prefer the SQL standard)
- For the self-referential FK: `parent_part_id INTEGER REFERENCES part(id)`
- CHECK constraints can reference multiple columns: `CHECK (end_date IS NULL OR end_date > start_date)`
- If you get a "relation does not exist" error, you're trying to reference a table that hasn't been created yet — check the creation order

## Verification

After creating all tables, run `verify.sql` to check your work:

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-1-ddl/verify.sql
```

You can also inspect your tables interactively:

```sql
\dt                    -- list all tables
\d installation        -- describe the installation table
\d part                -- check the self-referential FK
```
