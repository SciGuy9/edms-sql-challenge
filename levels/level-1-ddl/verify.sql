-- Level 1 Verification: Check that all tables and constraints exist

-- Check all 11 tables exist
DO $$
DECLARE
    expected_tables TEXT[] := ARRAY[
        'installation', 'department', 'staff_member', 'project',
        'project_member', 'document', 'document_version', 'part',
        'part_document', 'cad_model', 'cad_model_version'
    ];
    tbl TEXT;
    tbl_count INTEGER;
BEGIN
    FOREACH tbl IN ARRAY expected_tables LOOP
        SELECT COUNT(*) INTO tbl_count
        FROM information_schema.tables
        WHERE table_schema = 'public' AND table_name = tbl;

        IF tbl_count = 0 THEN
            RAISE NOTICE 'FAIL: Table "%" does not exist', tbl;
        ELSE
            RAISE NOTICE 'PASS: Table "%" exists', tbl;
        END IF;
    END LOOP;
END $$;

-- Check self-referential FK on part table
DO $$
DECLARE
    fk_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO fk_count
    FROM information_schema.table_constraints tc
    JOIN information_schema.key_column_usage kcu
        ON tc.constraint_name = kcu.constraint_name
    JOIN information_schema.constraint_column_usage ccu
        ON tc.constraint_name = ccu.constraint_name
    WHERE tc.table_name = 'part'
      AND tc.constraint_type = 'FOREIGN KEY'
      AND kcu.column_name = 'parent_part_id'
      AND ccu.table_name = 'part';

    IF fk_count > 0 THEN
        RAISE NOTICE 'PASS: Self-referential FK on part.parent_part_id exists';
    ELSE
        RAISE NOTICE 'FAIL: Self-referential FK on part.parent_part_id is missing';
    END IF;
END $$;

-- Check UNIQUE constraint on (document_id, version_number) in document_version
DO $$
DECLARE
    uq_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO uq_count
    FROM information_schema.table_constraints
    WHERE table_name = 'document_version'
      AND constraint_type = 'UNIQUE';

    IF uq_count > 0 THEN
        RAISE NOTICE 'PASS: UNIQUE constraint exists on document_version';
    ELSE
        RAISE NOTICE 'FAIL: UNIQUE constraint missing on document_version';
    END IF;
END $$;

-- Check UNIQUE constraint on (project_id, staff_id) in project_member
DO $$
DECLARE
    uq_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO uq_count
    FROM information_schema.table_constraints
    WHERE table_name = 'project_member'
      AND constraint_type = 'UNIQUE';

    IF uq_count > 0 THEN
        RAISE NOTICE 'PASS: UNIQUE constraint exists on project_member';
    ELSE
        RAISE NOTICE 'FAIL: UNIQUE constraint missing on project_member';
    END IF;
END $$;

-- Check composite PK on part_document
DO $$
DECLARE
    pk_cols INTEGER;
BEGIN
    SELECT COUNT(*) INTO pk_cols
    FROM information_schema.key_column_usage kcu
    JOIN information_schema.table_constraints tc
        ON kcu.constraint_name = tc.constraint_name
    WHERE tc.table_name = 'part_document'
      AND tc.constraint_type = 'PRIMARY KEY';

    IF pk_cols = 2 THEN
        RAISE NOTICE 'PASS: Composite PK on part_document (2 columns)';
    ELSE
        RAISE NOTICE 'FAIL: Expected 2-column PK on part_document, got %', pk_cols;
    END IF;
END $$;

-- Check CHECK constraint on installation.status
DO $$
DECLARE
    chk_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO chk_count
    FROM information_schema.table_constraints
    WHERE table_name = 'installation'
      AND constraint_type = 'CHECK'
      AND constraint_name != 'installation_pkey';

    IF chk_count > 0 THEN
        RAISE NOTICE 'PASS: CHECK constraint exists on installation';
    ELSE
        RAISE NOTICE 'FAIL: CHECK constraint missing on installation';
    END IF;
END $$;

-- Check CHECK constraint on project (status and/or date)
DO $$
DECLARE
    chk_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO chk_count
    FROM information_schema.table_constraints
    WHERE table_name = 'project'
      AND constraint_type = 'CHECK';

    IF chk_count >= 2 THEN
        RAISE NOTICE 'PASS: CHECK constraints exist on project (found %)', chk_count;
    ELSIF chk_count = 1 THEN
        RAISE NOTICE 'PARTIAL: Only 1 CHECK constraint on project (expected 2: status + date)';
    ELSE
        RAISE NOTICE 'FAIL: No CHECK constraints on project';
    END IF;
END $$;

-- Test: inserting invalid installation status should fail
DO $$
BEGIN
    INSERT INTO installation (code, name, status)
    VALUES ('TEST_INVALID', 'Test', 'invalid_status');

    -- If we get here, the CHECK constraint is missing
    RAISE NOTICE 'FAIL: installation accepted invalid status (CHECK constraint missing)';

    -- Clean up
    DELETE FROM installation WHERE code = 'TEST_INVALID';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'PASS: installation correctly rejects invalid status';
END $$;

-- Summary
DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '=== Level 1 verification complete ===';
    RAISE NOTICE 'Review the PASS/FAIL messages above.';
    RAISE NOTICE 'You can also run \dt to list tables and \d table_name to inspect them.';
END $$;
