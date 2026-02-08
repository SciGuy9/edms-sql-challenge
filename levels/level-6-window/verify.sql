-- Level 6 Verification

DO $$
DECLARE
    cnt INTEGER;
BEGIN
    RAISE NOTICE '=== Level 6 Window Function Verification ===';
    RAISE NOTICE '';

    -- Task 6.1: All staff should be ranked (20 staff total)
    WITH author_counts AS (
        SELECT s.id, s.department_id,
               COUNT(dv.id) AS version_count
        FROM staff_member s
        LEFT JOIN document_version dv ON dv.authored_by = s.id
        GROUP BY s.id, s.department_id
    )
    SELECT COUNT(*) INTO cnt FROM (
        SELECT RANK() OVER (PARTITION BY department_id ORDER BY version_count DESC) AS r
        FROM author_counts
    ) sub;
    IF cnt = 20 THEN
        RAISE NOTICE 'Task 6.1 PASS: All 20 staff members ranked';
    ELSE
        RAISE NOTICE 'Task 6.1 FAIL: expected 20 ranked rows, got %', cnt;
    END IF;

    -- Task 6.2: Every document should have a row number
    SELECT COUNT(*) INTO cnt FROM (
        SELECT ROW_NUMBER() OVER (PARTITION BY d.project_id ORDER BY d.created_at) AS rn
        FROM document d
    ) sub;
    IF cnt = 30 THEN
        RAISE NOTICE 'Task 6.2 PASS: 30 documents numbered';
    ELSE
        RAISE NOTICE 'Task 6.2 FAIL: expected 30, got %', cnt;
    END IF;

    -- Task 6.3: Running total check - active projects
    SELECT COUNT(*) INTO cnt FROM project WHERE status = 'active';
    RAISE NOTICE 'Task 6.3 INFO: % active projects for running total', cnt;

    -- Task 6.4: LAG produces NULLs for first versions
    SELECT COUNT(*) INTO cnt FROM (
        SELECT LAG(dv.file_size_bytes) OVER (
            PARTITION BY dv.document_id ORDER BY dv.version_number
        ) AS prev_size
        FROM document_version dv
    ) sub
    WHERE prev_size IS NULL;
    -- Should equal the number of distinct documents (each has a v1 with no predecessor)
    IF cnt = 30 THEN
        RAISE NOTICE 'Task 6.4 PASS: 30 NULL previous sizes (one per document''s first version)';
    ELSE
        RAISE NOTICE 'Task 6.4 INFO: % NULL previous sizes (expected 30)', cnt;
    END IF;

    -- Task 6.7: Monthly data exists
    SELECT COUNT(DISTINCT date_trunc('month', created_at)) INTO cnt
    FROM document_version;
    RAISE NOTICE 'Task 6.7 INFO: document versions span % distinct months', cnt;

    -- Task 6.8: NTILE(4) check - parts with weights
    SELECT COUNT(*) INTO cnt FROM part WHERE unit_weight_kg IS NOT NULL;
    RAISE NOTICE 'Task 6.8 INFO: % parts with weights for quartile analysis', cnt;

    RAISE NOTICE '';
    RAISE NOTICE '=== Level 6 verification complete ===';
END $$;
