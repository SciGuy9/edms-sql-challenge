-- Level 3: Query Solutions

-- Task 3.1: Operational installations by age
SELECT code, name, commissioning_year
FROM installation
WHERE status = 'operational'
ORDER BY commissioning_year ASC;

-- Task 3.2: Staff in TE-MSC department
SELECT s.first_name || ' ' || s.last_name AS full_name,
       s.email,
       s.role
FROM staff_member s
JOIN department d ON s.department_id = d.id
WHERE d.code = 'TE-MSC';

-- Task 3.3: Active projects with installation name
SELECT p.code AS project_code,
       p.name AS project_name,
       i.name AS installation_name,
       p.budget_chf
FROM project p
JOIN installation i ON p.installation_id = i.id
WHERE p.status = 'active'
ORDER BY p.budget_chf DESC;

-- Task 3.4: Documents with their creators
SELECT d.document_number,
       d.title,
       d.doc_type,
       s.first_name || ' ' || s.last_name AS created_by_name
FROM document d
JOIN staff_member s ON d.created_by = s.id
ORDER BY d.document_number;

-- Task 3.5: Document versions in review
SELECT d.title,
       dv.version_number,
       s.first_name || ' ' || s.last_name AS author_name
FROM document_version dv
JOIN document d ON dv.document_id = d.id
JOIN staff_member s ON dv.authored_by = s.id
WHERE dv.status = 'in_review';

-- Task 3.6: Children of LHC Main Dipole Assembly (self-JOIN)
SELECT child.part_number,
       child.name,
       child.part_type,
       child.quantity
FROM part child
JOIN part parent ON child.parent_part_id = parent.id
WHERE parent.name = 'LHC Main Dipole Assembly';

-- Task 3.7a: All staff with their project assignments (LEFT JOIN)
SELECT s.first_name || ' ' || s.last_name AS full_name,
       p.code AS project_code,
       pm.role_in_project
FROM staff_member s
LEFT JOIN project_member pm ON s.id = pm.staff_id
LEFT JOIN project p ON pm.project_id = p.id
ORDER BY s.last_name, s.first_name;

-- Task 3.7b: Staff without any project assignments
SELECT s.first_name || ' ' || s.last_name AS full_name,
       s.email,
       s.role
FROM staff_member s
LEFT JOIN project_member pm ON s.id = pm.staff_id
WHERE pm.id IS NULL;

-- Task 3.8: Parts without documentation
SELECT p.part_number, p.name
FROM part p
LEFT JOIN part_document pd ON p.id = pd.part_id
WHERE pd.part_id IS NULL
ORDER BY p.part_number;

-- Task 3.9: CAD models with part name and all versions
SELECT p.name AS part_name,
       cm.model_name,
       cm.cad_tool,
       cmv.version_number,
       cmv.file_format,
       cmv.status
FROM cad_model cm
JOIN part p ON cm.part_id = p.id
JOIN cad_model_version cmv ON cmv.cad_model_id = cm.id
ORDER BY cm.model_name, cmv.version_number;

-- Task 3.10: Restricted and sensitive documents with project and installation
SELECT d.title,
       d.visibility,
       p.name AS project_name,
       i.name AS installation_name
FROM document d
JOIN project p ON d.project_id = p.id
JOIN installation i ON p.installation_id = i.id
WHERE d.visibility IN ('restricted', 'sensitive')
ORDER BY d.visibility, d.title;
