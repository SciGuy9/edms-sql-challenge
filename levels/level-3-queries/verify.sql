-- Level 3 Verification

DO $$
DECLARE
    cnt INTEGER;
    first_code VARCHAR;
BEGIN
    RAISE NOTICE '=== Level 3 Query Verification ===';
    RAISE NOTICE '';

    -- Task 3.1: Operational installations
    SELECT COUNT(*) INTO cnt FROM installation WHERE status = 'operational';
    IF cnt = 4 THEN RAISE NOTICE 'Task 3.1 PASS: 4 operational installations';
    ELSE RAISE NOTICE 'Task 3.1 FAIL: expected 4 operational installations, got %', cnt; END IF;

    SELECT code INTO first_code FROM installation
    WHERE status = 'operational' ORDER BY commissioning_year ASC LIMIT 1;
    IF first_code = 'PS' THEN RAISE NOTICE 'Task 3.1 PASS: PS is the oldest';
    ELSE RAISE NOTICE 'Task 3.1 FAIL: expected PS as oldest, got %', first_code; END IF;

    -- Task 3.2: Staff in TE-MSC
    SELECT COUNT(*) INTO cnt
    FROM staff_member s JOIN department d ON s.department_id = d.id
    WHERE d.code = 'TE-MSC';
    IF cnt = 4 THEN RAISE NOTICE 'Task 3.2 PASS: 4 staff in TE-MSC';
    ELSE RAISE NOTICE 'Task 3.2 FAIL: expected 4 staff in TE-MSC, got %', cnt; END IF;

    -- Task 3.3: Active projects
    SELECT COUNT(*) INTO cnt FROM project WHERE status = 'active';
    IF cnt = 4 THEN RAISE NOTICE 'Task 3.3 PASS: 4 active projects';
    ELSE RAISE NOTICE 'Task 3.3 FAIL: expected 4 active projects, got %', cnt; END IF;

    -- Task 3.4: Documents with creators
    SELECT COUNT(*) INTO cnt FROM document d JOIN staff_member s ON d.created_by = s.id;
    IF cnt = 30 THEN RAISE NOTICE 'Task 3.4 PASS: 30 documents with creators';
    ELSE RAISE NOTICE 'Task 3.4 FAIL: expected 30, got %', cnt; END IF;

    -- Task 3.5: Versions in review
    SELECT COUNT(*) INTO cnt FROM document_version WHERE status = 'in_review';
    IF cnt = 5 THEN RAISE NOTICE 'Task 3.5 PASS: 5 versions in review';
    ELSE RAISE NOTICE 'Task 3.5 FAIL: expected 5 versions in review, got %', cnt; END IF;

    -- Task 3.6: LHC Dipole children
    SELECT COUNT(*) INTO cnt
    FROM part child JOIN part parent ON child.parent_part_id = parent.id
    WHERE parent.name = 'LHC Main Dipole Assembly';
    IF cnt = 4 THEN RAISE NOTICE 'Task 3.6 PASS: 4 children of LHC Dipole';
    ELSE RAISE NOTICE 'Task 3.6 FAIL: expected 4, got %', cnt; END IF;

    -- Task 3.7: Staff without projects
    SELECT COUNT(*) INTO cnt
    FROM staff_member s LEFT JOIN project_member pm ON s.id = pm.staff_id
    WHERE pm.id IS NULL;
    IF cnt = 1 THEN RAISE NOTICE 'Task 3.7 PASS: 1 staff member without projects';
    ELSE RAISE NOTICE 'Task 3.7 FAIL: expected 1, got %', cnt; END IF;

    -- Task 3.8: Parts without documents
    SELECT COUNT(*) INTO cnt
    FROM part p LEFT JOIN part_document pd ON p.id = pd.part_id
    WHERE pd.part_id IS NULL;
    RAISE NOTICE 'Task 3.8 INFO: % parts without documentation', cnt;

    -- Task 3.10: Restricted/sensitive documents
    SELECT COUNT(*) INTO cnt FROM document WHERE visibility IN ('restricted', 'sensitive');
    IF cnt = 5 THEN RAISE NOTICE 'Task 3.10 PASS: 5 restricted/sensitive documents';
    ELSE RAISE NOTICE 'Task 3.10 FAIL: expected 5, got %', cnt; END IF;

    RAISE NOTICE '';
    RAISE NOTICE '=== Level 3 verification complete ===';
END $$;
