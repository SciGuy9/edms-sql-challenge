-- Level 7 Verification: Check indexes and data scale

DO $$
DECLARE
    cnt BIGINT;
    idx_cnt INTEGER;
BEGIN
    RAISE NOTICE '=== Level 7 Optimization Verification ===';
    RAISE NOTICE '';

    -- Check bulk data was loaded
    SELECT COUNT(*) INTO cnt FROM document;
    IF cnt > 50000 THEN
        RAISE NOTICE 'PASS: document table has % rows (bulk data loaded)', cnt;
    ELSE
        RAISE NOTICE 'FAIL: document table has only % rows (run seed_bulk.sql first)', cnt;
    END IF;

    SELECT COUNT(*) INTO cnt FROM document_version;
    IF cnt > 100000 THEN
        RAISE NOTICE 'PASS: document_version table has % rows', cnt;
    ELSE
        RAISE NOTICE 'FAIL: document_version table has only % rows', cnt;
    END IF;

    SELECT COUNT(*) INTO cnt FROM part;
    IF cnt > 2000 THEN
        RAISE NOTICE 'PASS: part table has % rows', cnt;
    ELSE
        RAISE NOTICE 'FAIL: part table has only % rows', cnt;
    END IF;

    RAISE NOTICE '';
    RAISE NOTICE '=== Index Checks ===';

    -- Check expected indexes exist
    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_docver_status';
    IF idx_cnt > 0 THEN RAISE NOTICE 'PASS: idx_docver_status exists';
    ELSE RAISE NOTICE 'PENDING: idx_docver_status not yet created (Task 7.2)'; END IF;

    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_docver_doc_version';
    IF idx_cnt > 0 THEN RAISE NOTICE 'PASS: idx_docver_doc_version exists';
    ELSE RAISE NOTICE 'PENDING: idx_docver_doc_version not yet created (Task 7.3)'; END IF;

    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_docver_released';
    IF idx_cnt > 0 THEN RAISE NOTICE 'PASS: idx_docver_released exists';
    ELSE RAISE NOTICE 'PENDING: idx_docver_released not yet created (Task 7.4)'; END IF;

    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_part_parent';
    IF idx_cnt > 0 THEN RAISE NOTICE 'PASS: idx_part_parent exists';
    ELSE RAISE NOTICE 'PENDING: idx_part_parent not yet created (Task 7.5)'; END IF;

    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_doc_project';
    IF idx_cnt > 0 THEN RAISE NOTICE 'PASS: idx_doc_project exists';
    ELSE RAISE NOTICE 'PENDING: idx_doc_project not yet created (Task 7.6)'; END IF;

    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_doc_created_by';
    IF idx_cnt > 0 THEN RAISE NOTICE 'PASS: idx_doc_created_by exists';
    ELSE RAISE NOTICE 'PENDING: idx_doc_created_by not yet created (Task 7.6)'; END IF;

    -- Total user-created indexes
    RAISE NOTICE '';
    SELECT COUNT(*) INTO idx_cnt
    FROM pg_indexes
    WHERE schemaname = 'public'
      AND indexname LIKE 'idx_%';
    RAISE NOTICE 'Total custom indexes created: %', idx_cnt;

    -- Index usage summary
    RAISE NOTICE '';
    RAISE NOTICE '=== Index Usage Summary ===';
    RAISE NOTICE 'Run this query to see which indexes are being used:';
    RAISE NOTICE '';
    RAISE NOTICE 'SELECT indexrelname, idx_scan, idx_tup_read';
    RAISE NOTICE 'FROM pg_stat_user_indexes';
    RAISE NOTICE 'WHERE schemaname = ''public''';
    RAISE NOTICE 'ORDER BY idx_scan DESC;';

    RAISE NOTICE '';
    RAISE NOTICE '=== Level 7 verification complete ===';
END $$;
