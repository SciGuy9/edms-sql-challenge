# Level 5: Tracing the Assembly Tree

## Narrative

The Bill of Materials is a tree. To compute the total weight of the full LHC Dipole Assembly — including all sub-assemblies and their components to arbitrary depth — you need recursion. This is the heart of PLM data management.

## Objective

Write non-recursive and recursive CTEs to simplify complex queries and traverse the part hierarchy.

## SQL Concepts

- `WITH ... AS` (Common Table Expressions)
- `WITH RECURSIVE`
- Anchor member vs recursive member
- `UNION ALL`
- Tree traversal: depth tracking, path building
- Recursive aggregation

## Worked Example: Non-Recursive CTE

A CTE is like a temporary named result set:

```sql
-- Find projects and their document counts, then filter to the top 3
WITH project_doc_counts AS (
    SELECT p.id, p.code, p.name, COUNT(d.id) AS doc_count
    FROM project p
    JOIN document d ON d.project_id = p.id
    GROUP BY p.id, p.code, p.name
)
SELECT code, name, doc_count
FROM project_doc_counts
ORDER BY doc_count DESC
LIMIT 3;
```

## Worked Example: Recursive CTE

A recursive CTE has two parts connected by `UNION ALL`:

```sql
WITH RECURSIVE countdown AS (
    -- Anchor: starting point
    SELECT 5 AS n

    UNION ALL

    -- Recursive: references itself
    SELECT n - 1 FROM countdown WHERE n > 1
)
SELECT * FROM countdown;
-- Returns: 5, 4, 3, 2, 1
```

The anchor runs once. The recursive member runs repeatedly until it produces no new rows.

## Tasks

### Task 5.1: Released documents per project (non-recursive CTE)

Write a CTE called `released_versions` that finds, for each document, the highest version number that has status 'released'. Then join to `document` and `project` to show:
- Project name
- Document title
- Latest released version number

*Expected: documents that have at least one released version.*

### Task 5.2: Most prolific authors and their projects (chained CTEs)

Chain two CTEs:
1. `prolific_authors`: Find the top 3 staff members by number of document versions authored
2. `author_projects`: Find which projects those authors work on via `project_member`

Final SELECT: show author name, version count, and project codes.

### Task 5.3: BOM tree explosion (recursive CTE)

Starting from the top-level assembly 'LHC-DIP-ASM-001', retrieve ALL descendants at every level. Include a `depth` column.

```sql
WITH RECURSIVE bom_tree AS (
    -- Anchor: top-level assembly
    SELECT id, part_number, name, parent_part_id, 1 AS depth
    FROM part
    WHERE part_number = 'LHC-DIP-ASM-001'

    UNION ALL

    -- Recursive: children of current level
    SELECT p.id, p.part_number, p.name, p.parent_part_id, bt.depth + 1
    FROM part p
    JOIN bom_tree bt ON p.parent_part_id = bt.id
)
SELECT * FROM bom_tree ORDER BY depth, part_number;
```

*Expected: 1 assembly (depth 1) + 4 sub-assemblies (depth 2) + their components (depth 3).*

### Task 5.4: Total assembly weight (recursive aggregation)

Compute the total weight of the LHC Main Dipole Assembly, including all descendants. At each level, the weight contribution is `quantity * unit_weight_kg`.

**Hint:** First build the recursive tree (like Task 5.3), including `quantity` and `unit_weight_kg`, then SUM the products:

```sql
WITH RECURSIVE bom_weight AS (
    SELECT id, part_number, name, quantity, unit_weight_kg
    FROM part
    WHERE part_number = 'LHC-DIP-ASM-001'

    UNION ALL

    SELECT p.id, p.part_number, p.name, p.quantity, p.unit_weight_kg
    FROM part p
    JOIN bom_weight bw ON p.parent_part_id = bw.id
)
SELECT SUM(quantity * unit_weight_kg) AS total_weight_kg
FROM bom_weight;
```

### Task 5.5: Full path string for every part

Build a path for each part showing the full hierarchy as "Top Assembly > Sub-Assembly > Component". Use string concatenation (`||`) in the recursive step.

```sql
WITH RECURSIVE part_path AS (
    -- Anchor: top-level parts
    SELECT id, name, name AS full_path
    FROM part
    WHERE parent_part_id IS NULL

    UNION ALL

    -- Recursive: append child name
    SELECT p.id, p.name, pp.full_path || ' > ' || p.name
    FROM part p
    JOIN part_path pp ON p.parent_part_id = pp.id
)
SELECT full_path FROM part_path ORDER BY full_path;
```

*Expected: every part in the database with its full hierarchical path.*

### Task 5.6: Maximum BOM depth

Find the depth of the deepest part in the entire hierarchy. What is the maximum nesting level?

**Hint:** Use the recursive depth-tracking CTE from Task 5.3, but start from ALL top-level parts, then `SELECT MAX(depth)`.

*Expected: 3 (assembly -> sub_assembly -> component).*

### Task 5.7: Leaf parts with their paths and document counts

Find all **leaf parts** (parts with no children — their ID does not appear as any other part's `parent_part_id`). For each leaf, show:
- Full hierarchical path (from Task 5.5)
- Unit weight
- Number of linked documents

**Hint:** Combine the recursive CTE with a LEFT JOIN to `part_document` and filter for leaves:
```sql
WHERE p.id NOT IN (SELECT parent_part_id FROM part WHERE parent_part_id IS NOT NULL)
```

## Hints

- A recursive CTE MUST use `UNION ALL`, not `UNION` (which deduplicates and can cause issues)
- Always include a depth counter — it helps debugging and prevents runaway recursion
- The anchor member runs once; the recursive member runs repeatedly until no new rows are produced
- PostgreSQL has a default max recursion depth. For this dataset, you won't hit it
- To find leaf nodes: parts whose `id` does NOT appear in any other part's `parent_part_id`

## Verification

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-5-cte/verify.sql
```
