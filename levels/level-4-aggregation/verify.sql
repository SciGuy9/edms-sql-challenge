-- Level 4 Verification

DO $$
DECLARE
    cnt INTEGER;
    top_project VARCHAR;
    max_versions INTEGER;
BEGIN
    RAISE NOTICE '=== Level 4 Aggregation Verification ===';
    RAISE NOTICE '';

    -- Task 4.1: Documents per project
    SELECT p.code INTO top_project
    FROM project p JOIN document d ON d.project_id = p.id
    GROUP BY p.id, p.code ORDER BY COUNT(d.id) DESC LIMIT 1;
    IF top_project = 'LHC-DIP-MAINT-2024' THEN
        RAISE NOTICE 'Task 4.1 PASS: LHC-DIP-MAINT-2024 has the most documents';
    ELSE
        RAISE NOTICE 'Task 4.1 FAIL: expected LHC-DIP-MAINT-2024 as top, got %', top_project;
    END IF;

    -- Task 4.2: Departments with > 3 staff
    SELECT COUNT(*) INTO cnt FROM (
        SELECT d.id FROM department d
        JOIN staff_member s ON s.department_id = d.id
        GROUP BY d.id HAVING COUNT(s.id) > 3
    ) sub;
    IF cnt = 3 THEN RAISE NOTICE 'Task 4.2 PASS: 3 departments with > 3 staff';
    ELSE RAISE NOTICE 'Task 4.2 FAIL: expected 3, got %', cnt; END IF;

    -- Task 4.3: Installations with active project budgets
    SELECT COUNT(*) INTO cnt FROM (
        SELECT i.id FROM installation i
        JOIN project p ON p.installation_id = i.id
        WHERE p.status = 'active'
        GROUP BY i.id
    ) sub;
    IF cnt = 3 THEN RAISE NOTICE 'Task 4.3 PASS: 3 installations with active budgets';
    ELSE RAISE NOTICE 'Task 4.3 FAIL: expected 3, got %', cnt; END IF;

    -- Task 4.4: Max versions per document
    SELECT MAX(version_number) INTO max_versions FROM document_version;
    IF max_versions = 5 THEN RAISE NOTICE 'Task 4.4 PASS: max version number is 5';
    ELSE RAISE NOTICE 'Task 4.4 FAIL: expected max version 5, got %', max_versions; END IF;

    -- Task 4.7: Projects with > 3 documents
    SELECT COUNT(*) INTO cnt FROM (
        SELECT p.id FROM project p
        JOIN document d ON d.project_id = p.id
        GROUP BY p.id HAVING COUNT(d.id) > 3
    ) sub;
    IF cnt = 2 THEN RAISE NOTICE 'Task 4.7 PASS: 2 projects with > 3 documents';
    ELSE RAISE NOTICE 'Task 4.7 FAIL: expected 2, got %', cnt; END IF;

    -- Task 4.8: Staff not on any project
    SELECT COUNT(*) INTO cnt
    FROM staff_member WHERE id NOT IN (SELECT staff_id FROM project_member);
    IF cnt = 1 THEN RAISE NOTICE 'Task 4.8 PASS: 1 unassigned staff member';
    ELSE RAISE NOTICE 'Task 4.8 FAIL: expected 1, got %', cnt; END IF;

    -- Task 4.10: Most recent doc per project
    SELECT COUNT(*) INTO cnt FROM (
        SELECT d.id
        FROM document d
        WHERE d.created_at = (
            SELECT MAX(d2.created_at) FROM document d2
            WHERE d2.project_id = d.project_id
        )
    ) sub;
    IF cnt = 10 THEN RAISE NOTICE 'Task 4.10 PASS: 10 most-recent documents (one per project)';
    ELSE RAISE NOTICE 'Task 4.10 FAIL: expected 10, got %', cnt; END IF;

    RAISE NOTICE '';
    RAISE NOTICE '=== Level 4 verification complete ===';
END $$;
