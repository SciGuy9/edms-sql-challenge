-- Level 5 Verification

DO $$
DECLARE
    cnt INTEGER;
    max_d INTEGER;
    total_w NUMERIC;
BEGIN
    RAISE NOTICE '=== Level 5 CTE Verification ===';
    RAISE NOTICE '';

    -- Task 5.3: BOM tree for LHC Dipole
    WITH RECURSIVE bom_tree AS (
        SELECT id, 1 AS depth FROM part WHERE part_number = 'LHC-DIP-ASM-001'
        UNION ALL
        SELECT p.id, bt.depth + 1 FROM part p JOIN bom_tree bt ON p.parent_part_id = bt.id
    )
    SELECT COUNT(*) INTO cnt FROM bom_tree;
    IF cnt = 15 THEN
        RAISE NOTICE 'Task 5.3 PASS: LHC Dipole BOM has 15 parts total';
    ELSE
        RAISE NOTICE 'Task 5.3 FAIL: expected 15 parts in LHC Dipole BOM, got %', cnt;
    END IF;

    -- Check depth distribution
    WITH RECURSIVE bom_tree AS (
        SELECT id, 1 AS depth FROM part WHERE part_number = 'LHC-DIP-ASM-001'
        UNION ALL
        SELECT p.id, bt.depth + 1 FROM part p JOIN bom_tree bt ON p.parent_part_id = bt.id
    )
    SELECT COUNT(*) INTO cnt FROM bom_tree WHERE depth = 2;
    IF cnt = 4 THEN
        RAISE NOTICE 'Task 5.3 PASS: 4 sub-assemblies at depth 2';
    ELSE
        RAISE NOTICE 'Task 5.3 FAIL: expected 4 at depth 2, got %', cnt;
    END IF;

    -- Task 5.4: Total weight
    WITH RECURSIVE bom_weight AS (
        SELECT id, quantity, unit_weight_kg FROM part WHERE part_number = 'LHC-DIP-ASM-001'
        UNION ALL
        SELECT p.id, p.quantity, p.unit_weight_kg
        FROM part p JOIN bom_weight bw ON p.parent_part_id = bw.id
    )
    SELECT SUM(quantity * unit_weight_kg) INTO total_w FROM bom_weight;
    RAISE NOTICE 'Task 5.4 INFO: LHC Dipole total weight = % kg', total_w;

    -- Task 5.5: Path strings
    WITH RECURSIVE part_path AS (
        SELECT id, name AS full_path FROM part WHERE parent_part_id IS NULL
        UNION ALL
        SELECT p.id, pp.full_path || ' > ' || p.name
        FROM part p JOIN part_path pp ON p.parent_part_id = pp.id
    )
    SELECT COUNT(*) INTO cnt FROM part_path;
    IF cnt = (SELECT COUNT(*) FROM part) THEN
        RAISE NOTICE 'Task 5.5 PASS: path generated for all % parts', cnt;
    ELSE
        RAISE NOTICE 'Task 5.5 FAIL: expected paths for all parts, got %', cnt;
    END IF;

    -- Task 5.6: Max depth
    WITH RECURSIVE depth_tree AS (
        SELECT id, 1 AS depth FROM part WHERE parent_part_id IS NULL
        UNION ALL
        SELECT p.id, dt.depth + 1 FROM part p JOIN depth_tree dt ON p.parent_part_id = dt.id
    )
    SELECT MAX(depth) INTO max_d FROM depth_tree;
    IF max_d = 3 THEN
        RAISE NOTICE 'Task 5.6 PASS: max BOM depth is 3';
    ELSE
        RAISE NOTICE 'Task 5.6 FAIL: expected max depth 3, got %', max_d;
    END IF;

    -- Task 5.7: Leaf parts
    SELECT COUNT(*) INTO cnt
    FROM part p
    WHERE p.id NOT IN (SELECT parent_part_id FROM part WHERE parent_part_id IS NOT NULL);
    RAISE NOTICE 'Task 5.7 INFO: % leaf parts found', cnt;

    RAISE NOTICE '';
    RAISE NOTICE '=== Level 5 verification complete ===';
END $$;
