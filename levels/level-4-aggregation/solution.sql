-- Level 4: Aggregation Solutions

-- Task 4.1: Documents per project
SELECT p.code AS project_code,
       p.name AS project_name,
       COUNT(d.id) AS document_count
FROM project p
JOIN document d ON d.project_id = p.id
GROUP BY p.id, p.code, p.name
ORDER BY document_count DESC;

-- Task 4.2: Staff per department (only > 3)
SELECT d.code AS department_code,
       d.name AS department_name,
       COUNT(s.id) AS staff_count
FROM department d
JOIN staff_member s ON s.department_id = d.id
GROUP BY d.id, d.code, d.name
HAVING COUNT(s.id) > 3
ORDER BY staff_count DESC;

-- Task 4.3: Total active project budget per installation
SELECT i.name AS installation_name,
       SUM(p.budget_chf) AS total_active_budget
FROM installation i
JOIN project p ON p.installation_id = i.id
WHERE p.status = 'active'
GROUP BY i.id, i.name
ORDER BY total_active_budget DESC;

-- Task 4.4: Version count and latest date per document
SELECT d.document_number,
       d.title,
       COUNT(dv.id) AS version_count,
       MAX(dv.created_at) AS latest_version_date
FROM document d
JOIN document_version dv ON dv.document_id = d.id
GROUP BY d.id, d.document_number, d.title
ORDER BY version_count DESC;

-- Task 4.5: Total weight of direct children per assembly
SELECT parent.part_number AS parent_part_number,
       parent.name AS parent_name,
       SUM(child.quantity * child.unit_weight_kg) AS total_child_weight
FROM part child
JOIN part parent ON child.parent_part_id = parent.id
GROUP BY parent.id, parent.part_number, parent.name
ORDER BY total_child_weight DESC;

-- Task 4.6: Most prolific document version author
SELECT s.first_name || ' ' || s.last_name AS author_name,
       COUNT(dv.id) AS versions_authored
FROM document_version dv
JOIN staff_member s ON dv.authored_by = s.id
GROUP BY s.id, s.first_name, s.last_name
ORDER BY versions_authored DESC
LIMIT 1;

-- Task 4.7: Projects with more than 3 documents
SELECT p.code AS project_code,
       p.name AS project_name,
       COUNT(d.id) AS document_count
FROM project p
JOIN document d ON d.project_id = p.id
GROUP BY p.id, p.code, p.name
HAVING COUNT(d.id) > 3
ORDER BY document_count DESC;

-- Task 4.8: Staff not on any project (subquery approach)
SELECT first_name || ' ' || last_name AS full_name, email
FROM staff_member
WHERE id NOT IN (SELECT staff_id FROM project_member);

-- Alternative using NOT EXISTS:
-- SELECT s.first_name || ' ' || s.last_name AS full_name, s.email
-- FROM staff_member s
-- WHERE NOT EXISTS (
--     SELECT 1 FROM project_member pm WHERE pm.staff_id = s.id
-- );

-- Task 4.9: Average file size by format (released only)
SELECT dv.file_format,
       ROUND(AVG(dv.file_size_bytes)) AS avg_file_size_bytes,
       COUNT(*) AS version_count
FROM document_version dv
WHERE dv.status = 'released'
GROUP BY dv.file_format
ORDER BY avg_file_size_bytes DESC;

-- Task 4.10: Most recently created document per project (correlated subquery)
SELECT p.name AS project_name,
       d.title AS document_title,
       d.created_at
FROM document d
JOIN project p ON d.project_id = p.id
WHERE d.created_at = (
    SELECT MAX(d2.created_at)
    FROM document d2
    WHERE d2.project_id = d.project_id
)
ORDER BY p.name;
