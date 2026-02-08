-- Level 7: Bulk data generation for optimization exercises
-- This script adds ~50,000 documents, ~500,000 document versions,
-- and ~2,000 additional parts to make performance differences observable.

-- Ensure we have timing on
\timing on

DO $$
BEGIN
    RAISE NOTICE 'Starting bulk data generation...';
    RAISE NOTICE 'This may take a minute.';
END $$;

-- ============================================================
-- Bulk documents (~50,000)
-- ============================================================
INSERT INTO document (document_number, title, doc_type, project_id, created_by, created_at, visibility)
SELECT
    'EDMS-B' || LPAD(n::TEXT, 7, '0'),
    'Engineering Document ' || n || ' - ' ||
        (ARRAY['RF System Analysis', 'Magnet Specification', 'Cryogenic Report',
               'Beam Optics Study', 'Vacuum System Design', 'Safety Assessment',
               'Material Test Report', 'Assembly Procedure', 'Quality Control Report',
               'Thermal Analysis'])[1 + (n % 10)],
    (ARRAY['specification', 'drawing', 'report', 'ecr', 'manual', 'test_report'])[1 + (n % 6)],
    1 + (n % 10),
    1 + (n % 20),
    TIMESTAMP '2020-01-01' + (n * INTERVAL '10 minutes'),
    (ARRAY['public', 'internal', 'internal', 'internal', 'restricted', 'sensitive'])[1 + (n % 6)]
FROM generate_series(1, 50000) AS n;

DO $$
BEGIN RAISE NOTICE 'Bulk documents inserted.'; END $$;

-- ============================================================
-- Bulk document versions (~500,000)
-- Distribute 1-15 versions per document for the bulk documents
-- ============================================================
INSERT INTO document_version (document_id, version_number, status, file_size_bytes, file_format, authored_by, reviewed_by, created_at, released_at, change_summary)
SELECT
    d.id,
    v.version_number,
    CASE
        WHEN v.version_number < max_v.max_ver THEN
            (ARRAY['obsolete', 'obsolete', 'obsolete'])[1 + (v.version_number % 3)]
        WHEN v.version_number = max_v.max_ver AND random() < 0.4 THEN 'released'
        WHEN v.version_number = max_v.max_ver AND random() < 0.6 THEN 'approved'
        WHEN v.version_number = max_v.max_ver AND random() < 0.8 THEN 'in_review'
        ELSE 'in_work'
    END,
    (50000 + random() * 10000000)::BIGINT,
    (ARRAY['pdf', 'docx', 'xlsx', 'step', 'catia'])[1 + ((d.id + v.version_number) % 5)],
    1 + ((d.id + v.version_number) % 20),
    CASE WHEN random() < 0.6 THEN 1 + ((d.id + v.version_number + 3) % 20) ELSE NULL END,
    d.created_at + (v.version_number * INTERVAL '30 days'),
    CASE
        WHEN v.version_number < max_v.max_ver THEN NULL
        WHEN random() < 0.4 THEN d.created_at + (v.version_number * INTERVAL '30 days') + INTERVAL '7 days'
        ELSE NULL
    END,
    'Version ' || v.version_number || ' changes for document ' || d.document_number
FROM document d
CROSS JOIN LATERAL (
    SELECT generate_series(1, 1 + (d.id % 10)) AS version_number
) v
CROSS JOIN LATERAL (
    SELECT 1 + (d.id % 10) AS max_ver
) max_v
WHERE d.document_number LIKE 'EDMS-B%';

DO $$
BEGIN RAISE NOTICE 'Bulk document versions inserted.'; END $$;

-- ============================================================
-- Bulk parts (~2,000 additional parts, extending BOM depth)
-- ============================================================

-- Add more sub-assemblies under existing top-level assemblies
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status)
SELECT
    'BULK-SA-' || LPAD(n::TEXT, 4, '0'),
    'Sub-Assembly Module ' || n,
    'sub_assembly',
    (ARRAY[1, 2, 3])[1 + (n % 3)],  -- distribute across 3 top-level assemblies
    CASE (n % 3) WHEN 0 THEN 1 WHEN 1 THEN 2 ELSE 3 END,
    1 + (n % 4),
    (100 + random() * 5000)::NUMERIC(10,3),
    (ARRAY['Steel', 'Aluminium', 'Copper', 'Titanium', 'Composite'])[1 + (n % 5)],
    (ARRAY['design', 'prototype', 'production', 'production'])[1 + (n % 4)]
FROM generate_series(1, 200) AS n;

-- Add components under the new sub-assemblies
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status)
SELECT
    'BULK-CMP-' || LPAD(n::TEXT, 5, '0'),
    'Component Part ' || n || ' - ' ||
        (ARRAY['Bracket', 'Flange', 'Gasket', 'Bolt Assembly', 'Shield Plate',
               'Cooling Pipe', 'Sensor Mount', 'Cable Tray', 'Support Block', 'Shim Pack'])[1 + (n % 10)],
    'component',
    -- Parent is one of the bulk sub-assemblies (IDs start after the 42 seed parts)
    43 + (n % 200),
    CASE ((n % 200) % 3) WHEN 0 THEN 1 WHEN 1 THEN 2 ELSE 3 END,
    1 + (n % 8),
    (0.1 + random() * 500)::NUMERIC(10,3),
    (ARRAY['Steel', 'Aluminium', 'Copper', 'Titanium', 'Composite', 'Plastic',
           'Brass', 'Inconel', 'NbTi', 'Carbon fiber'])[1 + (n % 10)],
    (ARRAY['design', 'prototype', 'production', 'production', 'production'])[1 + (n % 5)]
FROM generate_series(1, 1800) AS n;

DO $$
BEGIN RAISE NOTICE 'Bulk parts inserted.'; END $$;

-- ============================================================
-- Bulk part_document links
-- ============================================================
INSERT INTO part_document (part_id, document_id, link_type)
SELECT DISTINCT ON (p.id, d.id)
    p.id,
    d.id,
    (ARRAY['specification', 'drawing', 'test_report'])[1 + ((p.id + d.id) % 3)]
FROM part p
CROSS JOIN LATERAL (
    SELECT id FROM document
    WHERE id = 31 + (p.id % 50000)
    LIMIT 1
) d
WHERE p.part_number LIKE 'BULK-%'
ON CONFLICT DO NOTHING;

DO $$
BEGIN RAISE NOTICE 'Bulk part_document links inserted.'; END $$;

-- ============================================================
-- Final counts
-- ============================================================
DO $$
DECLARE
    doc_cnt BIGINT;
    ver_cnt BIGINT;
    part_cnt BIGINT;
BEGIN
    SELECT COUNT(*) INTO doc_cnt FROM document;
    SELECT COUNT(*) INTO ver_cnt FROM document_version;
    SELECT COUNT(*) INTO part_cnt FROM part;

    RAISE NOTICE '';
    RAISE NOTICE '=== Bulk Data Generation Complete ===';
    RAISE NOTICE 'Total documents: %', doc_cnt;
    RAISE NOTICE 'Total document versions: %', ver_cnt;
    RAISE NOTICE 'Total parts: %', part_cnt;
    RAISE NOTICE '';
    RAISE NOTICE 'Ready for optimization exercises!';
END $$;
