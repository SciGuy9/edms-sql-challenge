-- Level 5: CTE and Recursive Query Solutions

-- Task 5.1: Released documents per project (non-recursive CTE)
WITH released_versions AS (
    SELECT document_id, MAX(version_number) AS latest_released_version
    FROM document_version
    WHERE status = 'released'
    GROUP BY document_id
)
SELECT p.name AS project_name,
       d.title AS document_title,
       rv.latest_released_version
FROM released_versions rv
JOIN document d ON d.id = rv.document_id
JOIN project p ON p.id = d.project_id
ORDER BY p.name, d.title;

-- Task 5.2: Most prolific authors and their projects (chained CTEs)
WITH prolific_authors AS (
    SELECT dv.authored_by AS staff_id,
           s.first_name || ' ' || s.last_name AS author_name,
           COUNT(*) AS version_count
    FROM document_version dv
    JOIN staff_member s ON dv.authored_by = s.id
    GROUP BY dv.authored_by, s.first_name, s.last_name
    ORDER BY version_count DESC
    LIMIT 3
),
author_projects AS (
    SELECT pa.author_name,
           pa.version_count,
           p.code AS project_code
    FROM prolific_authors pa
    JOIN project_member pm ON pm.staff_id = pa.staff_id
    JOIN project p ON p.id = pm.project_id
)
SELECT author_name, version_count, project_code
FROM author_projects
ORDER BY version_count DESC, author_name, project_code;

-- Task 5.3: BOM tree explosion for LHC Dipole
WITH RECURSIVE bom_tree AS (
    -- Anchor: top-level assembly
    SELECT id, part_number, name, parent_part_id, part_type, 1 AS depth
    FROM part
    WHERE part_number = 'LHC-DIP-ASM-001'

    UNION ALL

    -- Recursive: children of current level
    SELECT p.id, p.part_number, p.name, p.parent_part_id, p.part_type, bt.depth + 1
    FROM part p
    JOIN bom_tree bt ON p.parent_part_id = bt.id
)
SELECT depth,
       REPEAT('  ', depth - 1) || part_number AS indented_part_number,
       name,
       part_type
FROM bom_tree
ORDER BY depth, part_number;

-- Task 5.4: Total assembly weight (recursive aggregation)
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

-- Task 5.5: Full path string for every part
WITH RECURSIVE part_path AS (
    -- Anchor: top-level parts
    SELECT id, name, name AS full_path
    FROM part
    WHERE parent_part_id IS NULL

    UNION ALL

    -- Recursive: append child name to parent path
    SELECT p.id, p.name, pp.full_path || ' > ' || p.name
    FROM part p
    JOIN part_path pp ON p.parent_part_id = pp.id
)
SELECT full_path
FROM part_path
ORDER BY full_path;

-- Task 5.6: Maximum BOM depth
WITH RECURSIVE depth_tree AS (
    SELECT id, 1 AS depth
    FROM part
    WHERE parent_part_id IS NULL

    UNION ALL

    SELECT p.id, dt.depth + 1
    FROM part p
    JOIN depth_tree dt ON p.parent_part_id = dt.id
)
SELECT MAX(depth) AS max_depth FROM depth_tree;

-- Task 5.7: Leaf parts with paths and document counts
WITH RECURSIVE part_path AS (
    SELECT id, name, name AS full_path
    FROM part
    WHERE parent_part_id IS NULL

    UNION ALL

    SELECT p.id, p.name, pp.full_path || ' > ' || p.name
    FROM part p
    JOIN part_path pp ON p.parent_part_id = pp.id
)
SELECT pp.full_path,
       p.unit_weight_kg,
       COUNT(pd.document_id) AS linked_document_count
FROM part_path pp
JOIN part p ON pp.id = p.id
LEFT JOIN part_document pd ON p.id = pd.part_id
WHERE p.id NOT IN (
    SELECT parent_part_id FROM part WHERE parent_part_id IS NOT NULL
)
GROUP BY pp.full_path, p.unit_weight_kg
ORDER BY pp.full_path;
