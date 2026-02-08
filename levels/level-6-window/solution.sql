-- Level 6: Window Function Solutions

-- Task 6.1: Rank staff by authored versions within department
WITH author_counts AS (
    SELECT s.id,
           s.department_id,
           s.first_name,
           s.last_name,
           COUNT(dv.id) AS version_count
    FROM staff_member s
    LEFT JOIN document_version dv ON dv.authored_by = s.id
    GROUP BY s.id, s.department_id, s.first_name, s.last_name
)
SELECT d.code AS department_code,
       ac.first_name || ' ' || ac.last_name AS staff_name,
       ac.version_count,
       RANK() OVER (
           PARTITION BY ac.department_id
           ORDER BY ac.version_count DESC
       ) AS dept_rank
FROM author_counts ac
JOIN department d ON d.id = ac.department_id
ORDER BY d.code, dept_rank;

-- Task 6.2: Document creation order within each project
SELECT p.code AS project_code,
       d.title,
       d.created_at,
       ROW_NUMBER() OVER (
           PARTITION BY d.project_id
           ORDER BY d.created_at
       ) AS creation_order
FROM document d
JOIN project p ON p.id = d.project_id
ORDER BY p.code, creation_order;

-- Task 6.3: Running total of active project budgets
SELECT code,
       name,
       start_date,
       budget_chf,
       SUM(budget_chf) OVER (ORDER BY start_date) AS running_total
FROM project
WHERE status = 'active'
ORDER BY start_date;

-- Task 6.4: File size change between versions (LAG)
SELECT d.document_number,
       dv.version_number,
       dv.file_size_bytes,
       LAG(dv.file_size_bytes) OVER (
           PARTITION BY dv.document_id
           ORDER BY dv.version_number
       ) AS prev_version_size,
       dv.file_size_bytes - LAG(dv.file_size_bytes) OVER (
           PARTITION BY dv.document_id
           ORDER BY dv.version_number
       ) AS size_change
FROM document_version dv
JOIN document d ON d.id = dv.document_id
ORDER BY d.document_number, dv.version_number;

-- Task 6.5: Top 3 staff per department by project count
WITH staff_project_counts AS (
    SELECT s.id,
           s.department_id,
           s.first_name,
           s.last_name,
           COUNT(pm.project_id) AS project_count
    FROM staff_member s
    LEFT JOIN project_member pm ON pm.staff_id = s.id
    GROUP BY s.id, s.department_id, s.first_name, s.last_name
),
ranked AS (
    SELECT d.code AS department_code,
           spc.first_name || ' ' || spc.last_name AS staff_name,
           spc.project_count,
           DENSE_RANK() OVER (
               PARTITION BY spc.department_id
               ORDER BY spc.project_count DESC
           ) AS project_rank
    FROM staff_project_counts spc
    JOIN department d ON d.id = spc.department_id
)
SELECT department_code, staff_name, project_count, project_rank
FROM ranked
WHERE project_rank <= 3
ORDER BY department_code, project_rank;

-- Task 6.6: Budget as percentage of installation total
SELECT p.code,
       i.name AS installation,
       p.budget_chf,
       SUM(p.budget_chf) OVER (PARTITION BY p.installation_id) AS installation_total,
       ROUND(100.0 * p.budget_chf /
           SUM(p.budget_chf) OVER (PARTITION BY p.installation_id), 1
       ) AS pct_of_installation
FROM project p
JOIN installation i ON i.id = p.installation_id
ORDER BY i.name, p.budget_chf DESC;

-- Task 6.7: Monthly document version production with cumulative total
WITH monthly AS (
    SELECT date_trunc('month', created_at) AS month,
           COUNT(*) AS versions_created
    FROM document_version
    GROUP BY date_trunc('month', created_at)
)
SELECT TO_CHAR(month, 'YYYY-MM') AS month,
       versions_created,
       SUM(versions_created) OVER (ORDER BY month) AS cumulative_total
FROM monthly
ORDER BY month;

-- Task 6.8: Part weight quartiles
SELECT name,
       unit_weight_kg,
       NTILE(4) OVER (ORDER BY unit_weight_kg) AS weight_quartile
FROM part
WHERE unit_weight_kg IS NOT NULL
ORDER BY unit_weight_kg;
