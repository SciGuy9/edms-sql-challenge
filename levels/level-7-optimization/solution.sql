-- Level 7: Optimization Solutions

-- Task 7.1: Baseline query
EXPLAIN ANALYZE
SELECT d.title, dv.version_number,
       s.first_name || ' ' || s.last_name AS author_name
FROM document_version dv
JOIN document d ON dv.document_id = d.id
JOIN staff_member s ON dv.authored_by = s.id
WHERE dv.status = 'in_review';

-- Task 7.2: B-tree index on status
CREATE INDEX idx_docver_status ON document_version(status);
ANALYZE document_version;

-- Re-run baseline
EXPLAIN ANALYZE
SELECT d.title, dv.version_number,
       s.first_name || ' ' || s.last_name AS author_name
FROM document_version dv
JOIN document d ON dv.document_id = d.id
JOIN staff_member s ON dv.authored_by = s.id
WHERE dv.status = 'in_review';

-- Task 7.3: Composite index
CREATE INDEX idx_docver_doc_version ON document_version(document_id, version_number);
ANALYZE document_version;

EXPLAIN ANALYZE
SELECT * FROM document_version
WHERE document_id = 100 AND version_number = (
    SELECT MAX(version_number) FROM document_version WHERE document_id = 100
);

-- Task 7.4: Partial index for released versions
CREATE INDEX idx_docver_released ON document_version(document_id)
WHERE status = 'released';
ANALYZE document_version;

EXPLAIN ANALYZE
SELECT document_id, MAX(version_number)
FROM document_version
WHERE status = 'released'
GROUP BY document_id;

-- Task 7.5: Index for recursive BOM queries
CREATE INDEX idx_part_parent ON part(parent_part_id);
ANALYZE part;

EXPLAIN ANALYZE
WITH RECURSIVE bom_tree AS (
    SELECT id, part_number, name, 1 AS depth
    FROM part WHERE part_number = 'LHC-DIP-ASM-001'
    UNION ALL
    SELECT p.id, p.part_number, p.name, bt.depth + 1
    FROM part p JOIN bom_tree bt ON p.parent_part_id = bt.id
)
SELECT * FROM bom_tree;

-- Task 7.6: Foreign key indexes on document
CREATE INDEX idx_doc_project ON document(project_id);
CREATE INDEX idx_doc_created_by ON document(created_by);
ANALYZE document;

EXPLAIN ANALYZE
SELECT d.title, p.name AS project_name,
       s.first_name || ' ' || s.last_name AS creator
FROM document d
JOIN project p ON d.project_id = p.id
JOIN staff_member s ON d.created_by = s.id
WHERE p.status = 'active';

-- Task 7.7: Low-cardinality index (likely not used)
CREATE INDEX idx_staff_role ON staff_member(role);
ANALYZE staff_member;

EXPLAIN ANALYZE
SELECT * FROM staff_member WHERE role = 'engineer';
-- Expected: Seq Scan (table too small, low cardinality)

-- Task 7.8: Check index usage statistics
SELECT indexrelname AS index_name,
       idx_scan AS times_used,
       idx_tup_read AS rows_read,
       idx_tup_fetch AS rows_fetched
FROM pg_stat_user_indexes
WHERE schemaname = 'public'
ORDER BY idx_scan DESC;

SELECT relname AS table_name,
       seq_scan,
       seq_tup_read,
       idx_scan,
       idx_tup_fetch
FROM pg_stat_user_tables
WHERE schemaname = 'public'
ORDER BY seq_tup_read DESC;
