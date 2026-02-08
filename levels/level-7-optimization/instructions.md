# Level 7: High Luminosity Upgrade — Scaling to Millions

## Narrative

The lab is expanding. The database will soon hold hundreds of thousands of documents and parts. Your queries from previous levels are slowing down. Time to analyze, index, and optimize.

## Objective

Use EXPLAIN ANALYZE to read query plans, create indexes, and measure performance improvements.

## SQL Concepts

- `EXPLAIN` and `EXPLAIN ANALYZE`
- Sequential scan vs index scan
- B-tree indexes
- Composite indexes
- Partial indexes
- Index selectivity
- `pg_stat_user_indexes` and `pg_stat_user_tables`

## Prerequisites

First, load the bulk data to make performance differences observable:

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-7-optimization/seed_bulk.sql
```

This adds ~50,000 documents, ~500,000 document versions, and ~2,000 parts.

## Worked Example: Reading EXPLAIN Output

```sql
EXPLAIN ANALYZE
SELECT * FROM document_version WHERE status = 'released';
```

Before indexing, you'll see something like:

```
Seq Scan on document_version  (cost=0.00..12345.00 rows=50000 width=120)
  (actual time=0.02..85.3 rows=83000 loops=1)
  Filter: ((status)::text = 'released'::text)
  Rows Removed by Filter: 417000
Planning Time: 0.1 ms
Execution Time: 95.5 ms
```

Key things to look for:
- **Seq Scan**: The database reads every row in the table
- **Rows Removed by Filter**: How many rows were read but didn't match
- **Execution Time**: How long it took

## Tasks

### Task 7.1: Baseline — EXPLAIN ANALYZE a query

Run EXPLAIN ANALYZE on this query (from Task 3.5):

```sql
EXPLAIN ANALYZE
SELECT d.title, dv.version_number,
       s.first_name || ' ' || s.last_name AS author_name
FROM document_version dv
JOIN document d ON dv.document_id = d.id
JOIN staff_member s ON dv.authored_by = s.id
WHERE dv.status = 'in_review';
```

Record:
- What scan types are used? (Seq Scan, Index Scan, etc.)
- What is the execution time?

### Task 7.2: Create a B-tree index on document_version.status

```sql
CREATE INDEX idx_docver_status ON document_version(status);
ANALYZE document_version;
```

Re-run the EXPLAIN ANALYZE from Task 7.1. What changed?

*Expect: The Seq Scan on document_version may become an Index Scan or Bitmap Index Scan.*

### Task 7.3: Composite index on document_version

Create a composite index:

```sql
CREATE INDEX idx_docver_doc_version ON document_version(document_id, version_number);
ANALYZE document_version;
```

Run EXPLAIN ANALYZE on:
```sql
SELECT * FROM document_version
WHERE document_id = 100 AND version_number = (
    SELECT MAX(version_number) FROM document_version WHERE document_id = 100
);
```

Why does a composite index help here? The leftmost column (`document_id`) is used in both the outer query and the subquery.

### Task 7.4: Partial index for released versions

Create an index that only includes released versions:

```sql
CREATE INDEX idx_docver_released ON document_version(document_id)
WHERE status = 'released';
ANALYZE document_version;
```

Run EXPLAIN ANALYZE on:
```sql
SELECT document_id, MAX(version_number)
FROM document_version
WHERE status = 'released'
GROUP BY document_id;
```

Observe the partial index being used. This index is smaller and faster because it only contains a subset of rows.

### Task 7.5: Index for recursive BOM queries

Add an index on `part.parent_part_id`:

```sql
CREATE INDEX idx_part_parent ON part(parent_part_id);
ANALYZE part;
```

Run EXPLAIN ANALYZE on the recursive BOM query:

```sql
EXPLAIN ANALYZE
WITH RECURSIVE bom_tree AS (
    SELECT id, part_number, name, 1 AS depth
    FROM part WHERE part_number = 'LHC-DIP-ASM-001'
    UNION ALL
    SELECT p.id, p.part_number, p.name, bt.depth + 1
    FROM part p JOIN bom_tree bt ON p.parent_part_id = bt.id
)
SELECT * FROM bom_tree;
```

Compare the plan before and after the index.

### Task 7.6: Indexes on document foreign keys

Create indexes on frequently joined columns:

```sql
CREATE INDEX idx_doc_project ON document(project_id);
CREATE INDEX idx_doc_created_by ON document(created_by);
ANALYZE document;
```

Re-run a multi-table JOIN and compare.

### Task 7.7: An index that does NOT help

Create an index on `staff_member.role`:

```sql
CREATE INDEX idx_staff_role ON staff_member(role);
ANALYZE staff_member;
```

Run:
```sql
EXPLAIN ANALYZE SELECT * FROM staff_member WHERE role = 'engineer';
```

PostgreSQL will likely still use a Seq Scan. Why? Because `role` has low cardinality (only 5 distinct values) and `staff_member` is a small table. The optimizer knows it's cheaper to scan the whole table than to use the index.

### Task 7.8: Check index usage statistics

Query the PostgreSQL statistics views:

```sql
SELECT indexrelname AS index_name,
       idx_scan AS times_used,
       idx_tup_read AS rows_read,
       idx_tup_fetch AS rows_fetched
FROM pg_stat_user_indexes
WHERE schemaname = 'public'
ORDER BY idx_scan DESC;
```

Which indexes are being used? Which have never been scanned?

Also check table scan statistics:

```sql
SELECT relname AS table_name,
       seq_scan,
       seq_tup_read,
       idx_scan,
       idx_tup_fetch
FROM pg_stat_user_tables
WHERE schemaname = 'public'
ORDER BY seq_tup_read DESC;
```

### Task 7.9: Summary report

Write a summary listing:
1. Each index you created
2. The query it benefits
3. Before/after execution time
4. Whether the optimizer actually uses it
5. Any indexes you would drop (and why)

## Hints

- `EXPLAIN` shows the plan without executing; `EXPLAIN ANALYZE` runs the query and shows real timings
- After creating an index, always run `ANALYZE table_name` to update statistics
- Look for `Seq Scan` in the plan — this means a full table scan
- Indexes on low-cardinality columns (few distinct values) are rarely useful
- Composite indexes are most effective when the leftmost column appears in WHERE
- Partial indexes are powerful when you frequently query a specific subset of rows
- `EXPLAIN (ANALYZE, BUFFERS)` shows buffer/cache hits for even deeper analysis

## Verification

```bash
psql -h localhost -U engineer -d plm_edms -f levels/level-7-optimization/verify.sql
```
