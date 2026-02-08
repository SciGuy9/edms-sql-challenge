-- Level 2 Verification: Check seed data integrity and row counts

-- Row counts for all tables
DO $$
DECLARE
    cnt INTEGER;
BEGIN
    RAISE NOTICE '=== Row Count Checks ===';

    SELECT COUNT(*) INTO cnt FROM installation;
    IF cnt >= 5 THEN RAISE NOTICE 'PASS: installation has % rows (expected >= 5)', cnt;
    ELSE RAISE NOTICE 'FAIL: installation has % rows (expected >= 5)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM department;
    IF cnt >= 6 THEN RAISE NOTICE 'PASS: department has % rows (expected >= 6)', cnt;
    ELSE RAISE NOTICE 'FAIL: department has % rows (expected >= 6)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM staff_member;
    IF cnt >= 20 THEN RAISE NOTICE 'PASS: staff_member has % rows (expected >= 20)', cnt;
    ELSE RAISE NOTICE 'FAIL: staff_member has % rows (expected >= 20)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM project;
    IF cnt >= 10 THEN RAISE NOTICE 'PASS: project has % rows (expected >= 10)', cnt;
    ELSE RAISE NOTICE 'FAIL: project has % rows (expected >= 10)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM project_member;
    IF cnt >= 30 THEN RAISE NOTICE 'PASS: project_member has % rows (expected >= 30)', cnt;
    ELSE RAISE NOTICE 'FAIL: project_member has % rows (expected >= 30)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM document;
    IF cnt >= 30 THEN RAISE NOTICE 'PASS: document has % rows (expected >= 30)', cnt;
    ELSE RAISE NOTICE 'FAIL: document has % rows (expected >= 30)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM document_version;
    IF cnt >= 60 THEN RAISE NOTICE 'PASS: document_version has % rows (expected >= 60)', cnt;
    ELSE RAISE NOTICE 'FAIL: document_version has % rows (expected >= 60)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM part;
    IF cnt >= 40 THEN RAISE NOTICE 'PASS: part has % rows (expected >= 40)', cnt;
    ELSE RAISE NOTICE 'FAIL: part has % rows (expected >= 40)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM part_document;
    IF cnt >= 20 THEN RAISE NOTICE 'PASS: part_document has % rows (expected >= 20)', cnt;
    ELSE RAISE NOTICE 'FAIL: part_document has % rows (expected >= 20)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM cad_model;
    IF cnt >= 15 THEN RAISE NOTICE 'PASS: cad_model has % rows (expected >= 15)', cnt;
    ELSE RAISE NOTICE 'FAIL: cad_model has % rows (expected >= 15)', cnt; END IF;

    SELECT COUNT(*) INTO cnt FROM cad_model_version;
    IF cnt >= 30 THEN RAISE NOTICE 'PASS: cad_model_version has % rows (expected >= 30)', cnt;
    ELSE RAISE NOTICE 'FAIL: cad_model_version has % rows (expected >= 30)', cnt; END IF;
END $$;

-- BOM hierarchy checks
DO $$
DECLARE
    top_level INTEGER;
    max_depth INTEGER;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '=== BOM Hierarchy Checks ===';

    -- Top-level assemblies
    SELECT COUNT(*) INTO top_level FROM part WHERE parent_part_id IS NULL;
    IF top_level >= 3 THEN
        RAISE NOTICE 'PASS: % top-level assemblies (expected >= 3)', top_level;
    ELSE
        RAISE NOTICE 'FAIL: % top-level assemblies (expected >= 3)', top_level;
    END IF;

    -- Max depth check
    WITH RECURSIVE depth_check AS (
        SELECT id, 1 AS depth FROM part WHERE parent_part_id IS NULL
        UNION ALL
        SELECT p.id, dc.depth + 1 FROM part p JOIN depth_check dc ON p.parent_part_id = dc.id
    )
    SELECT MAX(depth) INTO max_depth FROM depth_check;

    IF max_depth >= 3 THEN
        RAISE NOTICE 'PASS: BOM depth is % (expected >= 3)', max_depth;
    ELSE
        RAISE NOTICE 'FAIL: BOM depth is % (expected >= 3)', max_depth;
    END IF;
END $$;

-- Document version distribution check
DO $$
DECLARE
    max_versions INTEGER;
    docs_with_multiple INTEGER;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '=== Document Version Distribution ===';

    SELECT MAX(version_number) INTO max_versions FROM document_version;
    RAISE NOTICE 'Max version number: %', max_versions;

    SELECT COUNT(DISTINCT document_id) INTO docs_with_multiple
    FROM document_version
    GROUP BY document_id
    HAVING COUNT(*) > 1;

    IF docs_with_multiple > 0 THEN
        RAISE NOTICE 'PASS: % documents have multiple versions', docs_with_multiple;
    ELSE
        RAISE NOTICE 'FAIL: No documents have multiple versions';
    END IF;
END $$;

-- FK integrity: all staff department_ids point to valid departments
DO $$
DECLARE
    orphans INTEGER;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '=== FK Integrity Checks ===';

    SELECT COUNT(*) INTO orphans
    FROM staff_member s
    WHERE s.department_id IS NOT NULL
      AND s.department_id NOT IN (SELECT id FROM department);

    IF orphans = 0 THEN
        RAISE NOTICE 'PASS: All staff department references are valid';
    ELSE
        RAISE NOTICE 'FAIL: % staff members reference non-existent departments', orphans;
    END IF;

    -- All part parent references are valid
    SELECT COUNT(*) INTO orphans
    FROM part p
    WHERE p.parent_part_id IS NOT NULL
      AND p.parent_part_id NOT IN (SELECT id FROM part);

    IF orphans = 0 THEN
        RAISE NOTICE 'PASS: All part parent references are valid';
    ELSE
        RAISE NOTICE 'FAIL: % parts reference non-existent parents', orphans;
    END IF;
END $$;

-- Summary
DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '=== Level 2 verification complete ===';
END $$;
