-- Level 2: Seed Data
-- Reference seed data for the PLM EDMS database.
-- Run the Level 1 solution.sql first to create the schema.

-- ============================================================
-- 2.1 Installations
-- ============================================================
INSERT INTO installation (code, name, description, commissioning_year, status) VALUES
    ('LHC',    'Large Hadron Collider',      'World''s largest and most powerful particle collider, 27 km circumference', 2008, 'operational'),
    ('SPS',    'Super Proton Synchrotron',    'Second-largest machine in the accelerator complex, 6.9 km circumference', 1976, 'operational'),
    ('LINAC4', 'Linear Accelerator 4',        'Newest linear accelerator, injects negative hydrogen ions into the PS Booster', 2020, 'operational'),
    ('FCC',    'Future Circular Collider',    'Next-generation 91 km circular collider, currently in design phase', NULL, 'construction'),
    ('PS',     'Proton Synchrotron',          'Oldest major accelerator still in operation, 628 m circumference', 1959, 'operational');

-- ============================================================
-- 2.2 Departments
-- ============================================================
INSERT INTO department (code, name, group_leader) VALUES
    ('BE-RF',  'Beams - Radio Frequency',                            'Dr. Elena Shaposhnikova'),
    ('TE-MSC', 'Technology - Magnets, Superconductors, Cryostats',   'Dr. Luca Bottura'),
    ('EN-ACE', 'Engineering - Accelerator Engineering',               'Dr. Roberto Losito'),
    ('EN-MME', 'Engineering - Mechanical and Materials Engineering',   'Dr. Stefano Burger'),
    ('IT-CDA', 'Information Technology - Controls, Data, Analytics',   'Dr. Alberto Di Meglio'),
    ('SY-ABT', 'Accelerators and Beam Transfer',                      'Dr. Brennan Goddard');

-- ============================================================
-- 2.3 Staff Members (20 people)
-- ============================================================
INSERT INTO staff_member (employee_number, first_name, last_name, email, department_id, role, hire_date) VALUES
    ('EMP-001', 'Marie',    'Dubois',     'marie.dubois@lab.org',     1, 'engineer',    '2015-03-15'),
    ('EMP-002', 'Stefan',   'Mueller',    'stefan.mueller@lab.org',   1, 'physicist',   '2012-09-01'),
    ('EMP-003', 'Anna',     'Kowalski',   'anna.kowalski@lab.org',    2, 'engineer',    '2018-06-20'),
    ('EMP-004', 'Marco',    'Rossi',      'marco.rossi@lab.org',      2, 'technician',  '2010-01-10'),
    ('EMP-005', 'Sophie',   'Laurent',    'sophie.laurent@lab.org',   3, 'designer',    '2019-11-05'),
    ('EMP-006', 'Hans',     'Weber',      'hans.weber@lab.org',       3, 'engineer',    '2008-04-22'),
    ('EMP-007', 'Isabelle', 'Martin',     'isabelle.martin@lab.org',  4, 'engineer',    '2016-07-14'),
    ('EMP-008', 'Pierre',   'Bernard',    'pierre.bernard@lab.org',   4, 'technician',  '2014-02-28'),
    ('EMP-009', 'Klaus',    'Schmidt',    'klaus.schmidt@lab.org',    5, 'manager',     '2005-10-01'),
    ('EMP-010', 'Elena',    'Petrov',     'elena.petrov@lab.org',     5, 'engineer',    '2017-08-15'),
    ('EMP-011', 'Thomas',   'Dupont',     'thomas.dupont@lab.org',    6, 'physicist',   '2011-03-20'),
    ('EMP-012', 'Katarina', 'Novak',      'katarina.novak@lab.org',   6, 'engineer',    '2020-01-15'),
    ('EMP-013', 'Andrea',   'Colombo',    'andrea.colombo@lab.org',   1, 'technician',  '2013-05-10'),
    ('EMP-014', 'Yuki',     'Tanaka',     'yuki.tanaka@lab.org',      2, 'designer',    '2021-09-01'),
    ('EMP-015', 'Lars',     'Johansson',  'lars.johansson@lab.org',   3, 'engineer',    '2009-12-01'),
    ('EMP-016', 'Chloe',    'Moreau',     'chloe.moreau@lab.org',     4, 'physicist',   '2022-03-15'),
    ('EMP-017', 'Dmitri',   'Volkov',     'dmitri.volkov@lab.org',    5, 'technician',  '2016-06-30'),
    ('EMP-018', 'Fiona',    'O''Brien',   'fiona.obrien@lab.org',     6, 'engineer',    '2018-11-20'),
    ('EMP-019', 'Raj',      'Patel',      'raj.patel@lab.org',        3, 'manager',     '2007-01-08'),
    ('EMP-020', 'Li',       'Chen',       'li.chen@lab.org',          2, 'engineer',    '2023-02-01');

-- ============================================================
-- 2.4 Projects (10 projects)
-- ============================================================
INSERT INTO project (code, name, installation_id, start_date, end_date, status, budget_chf) VALUES
    ('LHC-DIP-MAINT-2024',  'LHC Dipole Magnet Maintenance Campaign',    1, '2024-01-15', '2024-12-31', 'active',    12000000.00),
    ('LHC-CRYO-UPG-2025',   'LHC Cryogenics Upgrade Phase 2',            1, '2025-03-01', NULL,         'planning',  25000000.00),
    ('SPS-EXTR-RENOV',      'SPS Extraction System Renovation',           2, '2023-06-01', '2025-06-30', 'active',     8500000.00),
    ('SPS-RF-CAVITY',       'SPS RF Cavity Replacement',                  2, '2022-01-01', '2024-03-31', 'completed',  5200000.00),
    ('LINAC4-COMM-OPT',     'LINAC4 Commissioning Optimization',          3, '2021-09-01', '2023-12-31', 'completed',  3100000.00),
    ('FCC-PROT-MAG',        'FCC Prototype Magnet Development',           4, '2025-01-01', NULL,         'active',    45000000.00),
    ('FCC-CIVIL-ENG',       'FCC Civil Engineering Studies',              4, '2024-06-01', NULL,         'active',    15000000.00),
    ('PS-BEAM-INSTR',       'PS Beam Instrumentation Upgrade',            5, '2023-01-15', '2024-06-30', 'completed',  2800000.00),
    ('LHC-HL-TRIPLET',      'HL-LHC Inner Triplet Assembly',             1, '2024-04-01', NULL,         'active',    38000000.00),
    ('LINAC4-SRC-REPL',     'LINAC4 Ion Source Replacement',              3, '2025-06-01', NULL,         'planning',    950000.00);

-- ============================================================
-- 2.5 Project Members (35 assignments)
-- ============================================================
INSERT INTO project_member (project_id, staff_id, role_in_project, joined_date) VALUES
    -- LHC Dipole Maintenance
    (1, 3,  'lead',      '2024-01-15'),
    (1, 4,  'engineer',  '2024-01-15'),
    (1, 7,  'engineer',  '2024-02-01'),
    (1, 8,  'engineer',  '2024-02-01'),
    (1, 14, 'designer',  '2024-03-01'),
    -- LHC Cryogenics Upgrade
    (2, 6,  'lead',      '2025-03-01'),
    (2, 1,  'engineer',  '2025-03-01'),
    (2, 15, 'engineer',  '2025-03-15'),
    (2, 8,  'reviewer',  '2025-04-01'),
    -- SPS Extraction Renovation
    (3, 11, 'lead',      '2023-06-01'),
    (3, 12, 'engineer',  '2023-06-01'),
    (3, 18, 'engineer',  '2023-07-01'),
    (3, 5,  'designer',  '2023-08-01'),
    -- SPS RF Cavity
    (4, 1,  'lead',      '2022-01-01'),
    (4, 2,  'engineer',  '2022-01-01'),
    (4, 13, 'engineer',  '2022-02-15'),
    -- LINAC4 Commissioning
    (5, 15, 'lead',      '2021-09-01'),
    (5, 6,  'engineer',  '2021-09-01'),
    (5, 10, 'reviewer',  '2021-10-01'),
    -- FCC Prototype Magnet
    (6, 3,  'lead',      '2025-01-01'),
    (6, 4,  'engineer',  '2025-01-01'),
    (6, 20, 'engineer',  '2025-01-15'),
    (6, 14, 'designer',  '2025-02-01'),
    (6, 16, 'reviewer',  '2025-02-01'),
    -- FCC Civil Engineering
    (7, 19, 'lead',      '2024-06-01'),
    (7, 5,  'designer',  '2024-06-01'),
    (7, 7,  'engineer',  '2024-07-01'),
    -- PS Beam Instrumentation
    (8, 11, 'lead',      '2023-01-15'),
    (8, 17, 'engineer',  '2023-01-15'),
    (8, 2,  'reviewer',  '2023-02-01'),
    -- HL-LHC Inner Triplet
    (9, 6,  'lead',      '2024-04-01'),
    (9, 3,  'engineer',  '2024-04-01'),
    (9, 7,  'engineer',  '2024-05-01'),
    (9, 16, 'reviewer',  '2024-05-01'),
    -- LINAC4 Ion Source
    (10, 15, 'lead',     '2025-06-01');

-- ============================================================
-- 2.6 Documents (30 documents)
-- ============================================================
INSERT INTO document (document_number, title, doc_type, project_id, created_by, created_at, visibility) VALUES
    -- LHC Dipole Maintenance docs
    ('EDMS-2340001', 'LHC Dipole Cold Mass Inspection Procedure',        'specification', 1, 3,  '2024-01-20 09:00:00', 'internal'),
    ('EDMS-2340002', 'Dipole Magnet Disassembly Drawing Set',            'drawing',       1, 14, '2024-02-10 14:30:00', 'internal'),
    ('EDMS-2340003', 'Dipole Maintenance Campaign Progress Report Q1',   'report',        1, 3,  '2024-04-01 10:00:00', 'internal'),
    ('EDMS-2340004', 'Cold Mass Helium Leak Test Report',                'test_report',   1, 4,  '2024-03-15 11:00:00', 'restricted'),
    ('EDMS-2340005', 'Dipole Interconnection Torque Specification',      'specification', 1, 7,  '2024-02-20 08:00:00', 'internal'),
    -- LHC Cryogenics Upgrade docs
    ('EDMS-2350001', 'Cryogenics Upgrade Functional Specification',      'specification', 2, 6,  '2025-03-10 09:00:00', 'internal'),
    ('EDMS-2350002', 'New Cryoline Distribution Schematic',              'drawing',       2, 1,  '2025-04-05 13:00:00', 'internal'),
    ('EDMS-2350003', 'Cryogenics Safety Review Document',                'report',        2, 15, '2025-05-01 10:00:00', 'sensitive'),
    -- SPS Extraction docs
    ('EDMS-2360001', 'SPS Extraction Septum Replacement Spec',           'specification', 3, 11, '2023-07-10 09:00:00', 'internal'),
    ('EDMS-2360002', 'Kicker Magnet Assembly Drawing',                   'drawing',       3, 5,  '2023-08-20 15:00:00', 'internal'),
    ('EDMS-2360003', 'Extraction System Test Campaign Report',           'test_report',   3, 12, '2024-06-15 10:00:00', 'internal'),
    ('EDMS-2360004', 'ECR: Septum Vacuum Chamber Modification',         'ecr',           3, 18, '2024-01-10 11:00:00', 'internal'),
    -- SPS RF Cavity docs
    ('EDMS-2370001', 'RF Cavity Technical Specification v2',             'specification', 4, 1,  '2022-02-15 09:00:00', 'public'),
    ('EDMS-2370002', 'RF Cavity Assembly Drawings',                      'drawing',       4, 2,  '2022-03-20 14:00:00', 'internal'),
    ('EDMS-2370003', 'RF Cavity Power Test Results',                     'test_report',   4, 13, '2023-08-10 10:00:00', 'internal'),
    ('EDMS-2370004', 'RF Cavity Installation Manual',                    'manual',        4, 1,  '2023-06-01 09:00:00', 'public'),
    -- LINAC4 Commissioning docs
    ('EDMS-2380001', 'LINAC4 Beam Commissioning Procedure',             'specification', 5, 15, '2021-09-15 09:00:00', 'internal'),
    ('EDMS-2380002', 'LINAC4 RFQ Beam Current Measurements',            'test_report',   5, 6,  '2022-03-01 10:00:00', 'internal'),
    ('EDMS-2380003', 'LINAC4 Final Commissioning Report',               'report',        5, 15, '2023-11-30 10:00:00', 'public'),
    -- FCC Prototype Magnet docs
    ('EDMS-2390001', 'FCC Dipole Prototype Functional Specification',   'specification', 6, 3,  '2025-01-20 09:00:00', 'restricted'),
    ('EDMS-2390002', 'FCC 16T Dipole Coil Winding Drawing',             'drawing',       6, 14, '2025-03-01 14:00:00', 'restricted'),
    ('EDMS-2390003', 'FCC Magnet Material Test Report - Nb3Sn',         'test_report',   6, 20, '2025-04-15 10:00:00', 'restricted'),
    -- FCC Civil Engineering docs
    ('EDMS-2400001', 'FCC Tunnel Geology Survey Report',                'report',        7, 19, '2024-08-01 09:00:00', 'sensitive'),
    ('EDMS-2400002', 'FCC Shaft Design Specification',                  'specification', 7, 5,  '2024-09-15 10:00:00', 'internal'),
    -- PS Beam Instrumentation docs
    ('EDMS-2410001', 'PS BPM Upgrade Specification',                    'specification', 8, 11, '2023-02-01 09:00:00', 'internal'),
    ('EDMS-2410002', 'PS Wire Scanner Replacement Drawing',             'drawing',       8, 17, '2023-03-15 14:00:00', 'internal'),
    ('EDMS-2410003', 'PS Beam Position Monitor Test Results',           'test_report',   8, 2,  '2024-01-20 10:00:00', 'internal'),
    -- HL-LHC Inner Triplet docs
    ('EDMS-2420001', 'HL-LHC Inner Triplet Assembly Specification',     'specification', 9, 6,  '2024-04-15 09:00:00', 'internal'),
    ('EDMS-2420002', 'Inner Triplet Quadrupole Drawing Package',        'drawing',       9, 7,  '2024-06-01 14:00:00', 'internal'),
    -- LINAC4 Ion Source docs
    ('EDMS-2430001', 'LINAC4 Ion Source Replacement Specification',     'specification', 10, 15, '2025-06-15 09:00:00', 'internal');

-- ============================================================
-- 2.7 Document Versions (60 versions)
-- ============================================================
INSERT INTO document_version (document_id, version_number, status, file_size_bytes, file_format, authored_by, reviewed_by, created_at, released_at, change_summary) VALUES
    -- EDMS-2340001: 3 versions
    (1, 1, 'obsolete',   245000,  'docx', 3,  4,  '2024-01-20 09:00:00', NULL,                       'Initial draft'),
    (1, 2, 'obsolete',   312000,  'docx', 3,  7,  '2024-02-05 10:00:00', NULL,                       'Incorporated review comments'),
    (1, 3, 'released',   298000,  'pdf',  3,  7,  '2024-02-15 09:00:00', '2024-02-20 16:00:00',      'Final released version'),
    -- EDMS-2340002: 2 versions
    (2, 1, 'obsolete',   1520000, 'catia', 14, NULL, '2024-02-10 14:30:00', NULL,                     'Initial drawing set'),
    (2, 2, 'released',   1680000, 'pdf',   14, 3,    '2024-03-01 10:00:00', '2024-03-05 15:00:00',    'Updated with correct tolerances'),
    -- EDMS-2340003: 1 version
    (3, 1, 'released',   890000,  'pdf',  3,  19, '2024-04-01 10:00:00', '2024-04-05 12:00:00',      'Q1 progress report'),
    -- EDMS-2340004: 2 versions
    (4, 1, 'in_review',  156000,  'pdf',  4,  NULL, '2024-03-15 11:00:00', NULL,                     'Initial test results'),
    (4, 2, 'approved',   178000,  'pdf',  4,  3,    '2024-03-25 14:00:00', NULL,                     'Added statistical analysis'),
    -- EDMS-2340005: 2 versions
    (5, 1, 'released',   125000,  'pdf',  7,  6,  '2024-02-20 08:00:00', '2024-02-25 10:00:00',     'Initial torque specification'),
    (5, 2, 'released',   132000,  'pdf',  7,  6,  '2024-05-10 09:00:00', '2024-05-15 11:00:00',     'Revised torque values for sector 78'),
    -- EDMS-2350001: 2 versions
    (6, 1, 'in_review',  534000,  'docx', 6,  NULL, '2025-03-10 09:00:00', NULL,                     'First draft functional spec'),
    (6, 2, 'in_work',    612000,  'docx', 6,  NULL, '2025-04-20 11:00:00', NULL,                     'Incorporating review comments'),
    -- EDMS-2350002: 1 version
    (7, 1, 'in_work',    2340000, 'catia', 1, NULL, '2025-04-05 13:00:00', NULL,                     'Preliminary schematic'),
    -- EDMS-2350003: 1 version
    (8, 1, 'in_review',  780000,  'pdf',  15, NULL, '2025-05-01 10:00:00', NULL,                     'Safety review draft'),
    -- EDMS-2360001: 3 versions
    (9, 1, 'obsolete',   210000,  'docx', 11, NULL, '2023-07-10 09:00:00', NULL,                     'Initial specification'),
    (9, 2, 'obsolete',   256000,  'docx', 11, 2,    '2023-09-01 10:00:00', NULL,                     'Updated after design review'),
    (9, 3, 'released',   245000,  'pdf',  11, 2,    '2023-11-15 09:00:00', '2023-11-20 14:00:00',    'Released specification'),
    -- EDMS-2360002: 2 versions
    (10, 1, 'obsolete',  3200000, 'catia', 5,  NULL, '2023-08-20 15:00:00', NULL,                    'Initial assembly drawing'),
    (10, 2, 'released',  3450000, 'pdf',   5,  11,   '2024-01-05 10:00:00', '2024-01-10 16:00:00',   'Final assembly drawing'),
    -- EDMS-2360003: 1 version
    (11, 1, 'released',  1200000, 'pdf',  12, 11, '2024-06-15 10:00:00', '2024-06-20 15:00:00',     'Extraction test campaign results'),
    -- EDMS-2360004: 2 versions
    (12, 1, 'approved',  98000,   'pdf',  18, 11, '2024-01-10 11:00:00', NULL,                      'ECR for vacuum chamber modification'),
    (12, 2, 'released',  105000,  'pdf',  18, 11, '2024-02-15 09:00:00', '2024-02-20 10:00:00',     'ECR approved and released'),
    -- EDMS-2370001: 4 versions
    (13, 1, 'obsolete',  180000,  'docx', 1,  NULL, '2022-02-15 09:00:00', NULL,                    'Initial RF spec'),
    (13, 2, 'obsolete',  220000,  'docx', 1,  2,    '2022-05-10 10:00:00', NULL,                    'Added power requirements'),
    (13, 3, 'obsolete',  235000,  'pdf',  1,  2,    '2022-08-20 09:00:00', '2022-08-25 14:00:00',   'Released v3'),
    (13, 4, 'released',  242000,  'pdf',  1,  2,    '2023-01-15 10:00:00', '2023-01-20 16:00:00',   'Updated impedance specs'),
    -- EDMS-2370002: 2 versions
    (14, 1, 'obsolete',  4500000, 'catia', 2,  NULL, '2022-03-20 14:00:00', NULL,                   'Initial cavity drawings'),
    (14, 2, 'released',  4800000, 'pdf',   2,  1,    '2022-09-10 10:00:00', '2022-09-15 15:00:00',  'Final cavity drawings'),
    -- EDMS-2370003: 1 version
    (15, 1, 'released',  2100000, 'pdf',  13, 1,  '2023-08-10 10:00:00', '2023-08-15 14:00:00',    'Power test at full gradient'),
    -- EDMS-2370004: 1 version
    (16, 1, 'released',  1500000, 'pdf',  1,  13, '2023-06-01 09:00:00', '2023-06-05 16:00:00',    'Installation manual v1'),
    -- EDMS-2380001: 2 versions
    (17, 1, 'obsolete',  340000,  'docx', 15, NULL, '2021-09-15 09:00:00', NULL,                    'Initial commissioning procedure'),
    (17, 2, 'released',  380000,  'pdf',  15, 6,    '2022-01-10 10:00:00', '2022-01-15 14:00:00',   'Updated with lessons learned'),
    -- EDMS-2380002: 2 versions
    (18, 1, 'obsolete',  560000,  'xlsx', 6,  NULL, '2022-03-01 10:00:00', NULL,                    'Preliminary measurements'),
    (18, 2, 'released',  620000,  'pdf',  6,  15,   '2022-06-20 09:00:00', '2022-06-25 15:00:00',   'Final beam current report'),
    -- EDMS-2380003: 1 version
    (19, 1, 'released',  1800000, 'pdf',  15, 19, '2023-11-30 10:00:00', '2023-12-05 16:00:00',    'Final commissioning report'),
    -- EDMS-2390001: 2 versions
    (20, 1, 'in_review', 890000,  'docx', 3,  NULL, '2025-01-20 09:00:00', NULL,                    'Initial FCC dipole spec'),
    (20, 2, 'in_work',   1020000, 'docx', 3,  NULL, '2025-03-10 10:00:00', NULL,                    'Revised field requirements'),
    -- EDMS-2390002: 1 version
    (21, 1, 'in_work',   5600000, 'catia', 14, NULL, '2025-03-01 14:00:00', NULL,                   'Preliminary coil winding drawing'),
    -- EDMS-2390003: 1 version
    (22, 1, 'in_review', 430000,  'pdf',  20, NULL, '2025-04-15 10:00:00', NULL,                    'Nb3Sn wire test results'),
    -- EDMS-2400001: 1 version
    (23, 1, 'released',  3400000, 'pdf',  19, 9,  '2024-08-01 09:00:00', '2024-08-10 14:00:00',    'Geology survey complete'),
    -- EDMS-2400002: 2 versions
    (24, 1, 'in_review', 670000,  'docx', 5,  NULL, '2024-09-15 10:00:00', NULL,                    'Initial shaft design'),
    (24, 2, 'in_work',   720000,  'docx', 5,  NULL, '2025-01-10 09:00:00', NULL,                    'Revised with geotechnical data'),
    -- EDMS-2410001: 2 versions
    (25, 1, 'obsolete',  190000,  'docx', 11, NULL, '2023-02-01 09:00:00', NULL,                    'Initial BPM spec'),
    (25, 2, 'released',  215000,  'pdf',  11, 2,    '2023-04-20 10:00:00', '2023-04-25 15:00:00',   'Final BPM specification'),
    -- EDMS-2410002: 1 version
    (26, 1, 'released',  2800000, 'pdf',  17, 11, '2023-03-15 14:00:00', '2023-03-20 16:00:00',    'Wire scanner replacement drawing'),
    -- EDMS-2410003: 1 version
    (27, 1, 'released',  980000,  'pdf',  2,  11, '2024-01-20 10:00:00', '2024-01-25 14:00:00',    'BPM measurement results'),
    -- EDMS-2420001: 5 versions (the most versioned document)
    (28, 1, 'obsolete',  450000,  'docx', 6,  NULL, '2024-04-15 09:00:00', NULL,                    'Initial triplet spec'),
    (28, 2, 'obsolete',  520000,  'docx', 6,  3,    '2024-06-01 10:00:00', NULL,                    'Added alignment tolerances'),
    (28, 3, 'obsolete',  580000,  'docx', 6,  3,    '2024-08-15 09:00:00', NULL,                    'Revised cold mass interface'),
    (28, 4, 'in_review', 610000,  'pdf',  6,  NULL, '2024-11-01 10:00:00', NULL,                    'Pre-release review'),
    (28, 5, 'in_work',   640000,  'pdf',  6,  NULL, '2025-01-20 09:00:00', NULL,                    'Final corrections in progress'),
    -- EDMS-2420002: 1 version
    (29, 1, 'in_work',   7200000, 'catia', 7, NULL, '2024-06-01 14:00:00', NULL,                    'Preliminary quadrupole drawings'),
    -- EDMS-2430001: 1 version
    (30, 1, 'in_work',   145000,  'docx', 15, NULL, '2025-06-15 09:00:00', NULL,                    'Initial replacement spec');

-- ============================================================
-- 2.8 Parts - Bill of Materials (42 parts, 3-level hierarchy)
-- ============================================================

-- Top-level assemblies (depth 1)
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LHC-DIP-ASM-001', 'LHC Main Dipole Assembly',       'assembly', NULL, 1, 1, 35000.000, NULL,               'production'),
    ('SPS-EXT-ASM-001', 'SPS Extraction System Assembly',  'assembly', NULL, 2, 1, 12000.000, NULL,               'production'),
    ('LINAC4-RFQ-ASM-001', 'LINAC4 RFQ Assembly',         'assembly', NULL, 3, 1, 2500.000,  NULL,               'production');

-- LHC Dipole sub-assemblies (depth 2)
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LHC-DIP-COLD-001',  'Cold Mass Sub-Assembly',            'sub_assembly', 1, 1, 1, 24000.000, NULL,                'production'),
    ('LHC-DIP-CRYO-001',  'Cryostat Sub-Assembly',             'sub_assembly', 1, 1, 1, 8000.000,  NULL,                'production'),
    ('LHC-DIP-CONN-001',  'Interconnection Sub-Assembly',      'sub_assembly', 1, 1, 2, 1200.000,  NULL,                'production'),
    ('LHC-DIP-ENDCAP-001','End Cap Sub-Assembly',              'sub_assembly', 1, 1, 2, 450.000,   NULL,                'production');

-- LHC Dipole components (depth 3) - Cold Mass children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LHC-DIP-COIL-001',   'Superconducting Coil',        'component', 4, 1, 2, 2800.000, 'NbTi/Cu composite',    'production'),
    ('LHC-DIP-COLLAR-001', 'Coil Collar',                 'component', 4, 1, 2, 3200.000, 'Austenitic steel',     'production'),
    ('LHC-DIP-YOKE-001',   'Iron Yoke Lamination',        'component', 4, 1, 1, 12500.000,'Low-carbon steel',     'production'),
    ('LHC-DIP-WEDGE-001',  'Coil Wedge Spacer',           'component', 4, 1, 8, 45.000,   'Copper',               'production');

-- LHC Dipole components (depth 3) - Cryostat children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LHC-DIP-HVESS-001', 'Helium Vessel',                'component', 5, 1, 1, 3500.000, '316L Stainless steel', 'production'),
    ('LHC-DIP-THSH-001',  'Thermal Shield',               'component', 5, 1, 1, 1200.000, 'Aluminium alloy',      'production'),
    ('LHC-DIP-VAC-001',   'Vacuum Vessel',                'component', 5, 1, 1, 2800.000, 'Carbon steel',         'production');

-- LHC Dipole components (depth 3) - Interconnection children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LHC-DIP-BUS-001',    'Main Busbar',                 'component', 6, 1, 2, 180.000,  'NbTi/Cu composite',    'production'),
    ('LHC-DIP-BELLOW-001', 'Compensation Bellows',        'component', 6, 1, 2, 85.000,   '316L Stainless steel', 'production'),
    ('LHC-DIP-PLUG-001',   'RF Plug-in Module',           'component', 6, 1, 1, 12.000,   'Copper/BeCu',          'production');

-- LHC Dipole components (depth 3) - End Cap children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LHC-DIP-ECPLATE-001', 'End Plate',                  'component', 7, 1, 1, 320.000,  'Low-carbon steel',     'production'),
    ('LHC-DIP-ECSUP-001',   'End Support',                'component', 7, 1, 2, 45.000,   'Stainless steel',      'production');

-- SPS Extraction sub-assemblies (depth 2)
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('SPS-EXT-SEPT-001',  'Septum Magnet Sub-Assembly',      'sub_assembly', 2, 2, 1, 5500.000, NULL,              'production'),
    ('SPS-EXT-KICK-001',  'Kicker Magnet Sub-Assembly',      'sub_assembly', 2, 2, 4, 1200.000, NULL,              'production'),
    ('SPS-EXT-VAC-001',   'Extraction Vacuum Sub-Assembly',  'sub_assembly', 2, 2, 1, 800.000,  NULL,              'production');

-- SPS Extraction components (depth 3) - Septum children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('SPS-EXT-SCOIL-001',  'Septum Coil Pack',            'component', 21, 2, 1, 2200.000, 'Copper',              'production'),
    ('SPS-EXT-SYOKE-001',  'Septum Iron Yoke',            'component', 21, 2, 1, 3000.000, 'Grain-oriented steel', 'production'),
    ('SPS-EXT-SVAC-001',   'Septum Vacuum Chamber',       'component', 21, 2, 1, 180.000,  '316L Stainless steel', 'prototype');

-- SPS Extraction components (depth 3) - Kicker children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('SPS-EXT-KFMOD-001',  'Kicker Ferrite Module',       'component', 22, 2, 4, 85.000,   'NiZn Ferrite',        'production'),
    ('SPS-EXT-KPFN-001',   'Kicker PFN Unit',             'component', 22, 2, 1, 450.000,  NULL,                  'production'),
    ('SPS-EXT-KTANK-001',  'Kicker Tank',                 'component', 22, 2, 1, 380.000,  'Stainless steel',     'production');

-- SPS Extraction components (depth 3) - Vacuum children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('SPS-EXT-VPUMP-001',  'Ion Pump',                    'component', 23, 2, 4, 12.000,   NULL,                  'production'),
    ('SPS-EXT-VVALVE-001', 'Sector Valve',                'component', 23, 2, 2, 35.000,   'Stainless steel',     'production');

-- LINAC4 RFQ sub-assemblies (depth 2)
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LINAC4-RFQ-MOD-001', 'RFQ Module Section',             'sub_assembly', 3, 3, 3, 450.000,  NULL,              'production'),
    ('LINAC4-RFQ-COOL-001','RFQ Cooling Sub-Assembly',       'sub_assembly', 3, 3, 1, 120.000,  NULL,              'production'),
    ('LINAC4-RFQ-TUNE-001','RFQ Tuning Sub-Assembly',        'sub_assembly', 3, 3, 1, 80.000,   NULL,              'production');

-- LINAC4 RFQ components (depth 3) - Module children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LINAC4-RFQ-VANE-001',  'RFQ Vane',                  'component', 32, 3, 4, 35.000,  'OFE Copper',          'production'),
    ('LINAC4-RFQ-BODY-001',  'RFQ Body Segment',          'component', 32, 3, 1, 280.000, 'OFE Copper',          'production'),
    ('LINAC4-RFQ-SEAL-001',  'RF Gasket Seal',            'component', 32, 3, 2, 0.200,   'Copper-beryllium',    'production');

-- LINAC4 RFQ components (depth 3) - Cooling children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LINAC4-RFQ-CPIPE-001', 'Cooling Channel Pipe',      'component', 33, 3, 12, 2.500,  'Copper',              'production'),
    ('LINAC4-RFQ-CMAN-001',  'Cooling Manifold',          'component', 33, 3, 2,  15.000, 'Stainless steel',     'production');

-- LINAC4 RFQ components (depth 3) - Tuning children
INSERT INTO part (part_number, name, part_type, parent_part_id, installation_id, quantity, unit_weight_kg, material, status) VALUES
    ('LINAC4-RFQ-TSLUG-001', 'Tuning Slug',               'component', 34, 3, 24, 0.800,  'Aluminium',           'production'),
    ('LINAC4-RFQ-TPIST-001', 'Tuning Piston',             'component', 34, 3, 24, 0.150,  'Stainless steel',     'production');

-- ============================================================
-- 2.9 Part-Document Links (22 links)
-- ============================================================
INSERT INTO part_document (part_id, document_id, link_type) VALUES
    -- LHC Dipole parts linked to maintenance docs
    (1,  1,  'specification'),   -- Assembly -> Inspection Procedure
    (1,  2,  'drawing'),         -- Assembly -> Disassembly Drawing
    (4,  1,  'specification'),   -- Cold Mass -> Inspection Procedure
    (4,  4,  'test_report'),     -- Cold Mass -> Helium Leak Test
    (8,  5,  'specification'),   -- Superconducting Coil -> Torque Spec
    (6,  5,  'specification'),   -- Interconnection -> Torque Spec
    -- SPS Extraction parts linked to docs
    (2,  9,  'specification'),   -- SPS Assembly -> Septum Replacement Spec
    (22, 10, 'drawing'),         -- Kicker -> Assembly Drawing
    (21, 9,  'specification'),   -- Septum -> Replacement Spec
    (21, 11, 'test_report'),     -- Septum -> Test Campaign
    (25, 12, 'specification'),   -- Septum Vacuum Chamber -> ECR
    -- SPS RF Cavity parts (linking to cavity docs by project)
    (2,  13, 'specification'),   -- SPS Assembly -> RF Spec (project-level)
    -- LINAC4 parts linked to docs
    (3,  17, 'specification'),   -- LINAC4 RFQ Assembly -> Commissioning Procedure
    (3,  18, 'test_report'),     -- LINAC4 RFQ Assembly -> Beam Current Measurements
    (35, 17, 'specification'),   -- RFQ Vane -> Commissioning Procedure
    -- FCC docs linked to prototype parts (future, linking to project docs)
    (1,  20, 'specification'),   -- LHC Dipole Assembly -> FCC Dipole Spec (reference)
    -- HL-LHC parts
    (4,  28, 'specification'),   -- Cold Mass -> Triplet Assembly Spec
    (7,  29, 'drawing'),         -- End Cap -> Quadrupole Drawing
    -- PS parts
    (2,  25, 'specification'),   -- SPS Assembly -> BPM Spec (cross-reference)
    -- Additional cross-references
    (8,  20, 'specification'),   -- Coil -> FCC Dipole Spec (technology reference)
    (12, 1,  'specification'),   -- Helium Vessel -> Cold Mass Inspection
    (15, 5,  'specification');   -- Main Busbar -> Torque Spec

-- ============================================================
-- 2.10 CAD Models and Versions
-- ============================================================

-- CAD Models (15 models)
INSERT INTO cad_model (part_id, model_name, cad_tool, created_by, created_at) VALUES
    (1,  'LHC_Dipole_Assembly_Complete',    'catia_v5',    14, '2024-02-01 10:00:00'),
    (4,  'Cold_Mass_SubAsm',                'catia_v5',    14, '2024-02-05 10:00:00'),
    (8,  'Superconducting_Coil_Detail',     'catia_v5',    5,  '2024-02-10 10:00:00'),
    (9,  'Collar_Detail',                   'catia_v5',    5,  '2024-02-12 10:00:00'),
    (10, 'Yoke_Lamination_Detail',          'catia_v5',    7,  '2024-02-15 10:00:00'),
    (5,  'Cryostat_SubAsm',                 'catia_v5',    14, '2024-03-01 10:00:00'),
    (12, 'Helium_Vessel_Detail',            'catia_v5',    7,  '2024-03-05 10:00:00'),
    (2,  'SPS_Extraction_Assembly',         'catia_v6',    5,  '2023-08-15 10:00:00'),
    (21, 'Septum_Magnet_SubAsm',            'catia_v6',    5,  '2023-09-01 10:00:00'),
    (22, 'Kicker_Magnet_SubAsm',            'catia_v6',    5,  '2023-09-15 10:00:00'),
    (3,  'LINAC4_RFQ_Assembly',             'solidworks',  15, '2021-10-01 10:00:00'),
    (32, 'RFQ_Module_Section',              'solidworks',  15, '2021-10-15 10:00:00'),
    (35, 'RFQ_Vane_Detail',                 'solidworks',  6,  '2021-11-01 10:00:00'),
    (36, 'RFQ_Body_Segment_Detail',         'solidworks',  6,  '2021-11-15 10:00:00'),
    (6,  'Interconnection_SubAsm',          'catia_v5',    14, '2024-04-01 10:00:00');

-- CAD Model Versions (30 versions)
INSERT INTO cad_model_version (cad_model_id, version_number, file_size_bytes, file_format, status, created_at, checksum_sha256) VALUES
    -- LHC Dipole Assembly model: 3 versions
    (1, 1, 45000000, 'catproduct', 'obsolete',  '2024-02-01 10:00:00', 'a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2'),
    (1, 2, 48000000, 'catproduct', 'obsolete',  '2024-04-15 10:00:00', 'b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3'),
    (1, 3, 52000000, 'catproduct', 'released',  '2024-07-01 10:00:00', 'c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4'),
    -- Cold Mass model: 2 versions
    (2, 1, 32000000, 'catproduct', 'obsolete',  '2024-02-05 10:00:00', 'd4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5'),
    (2, 2, 35000000, 'catproduct', 'released',  '2024-05-20 10:00:00', 'e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6'),
    -- Coil model: 2 versions
    (3, 1, 18000000, 'catpart',    'obsolete',  '2024-02-10 10:00:00', 'f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4e5f6a1'),
    (3, 2, 19500000, 'catpart',    'released',  '2024-06-01 10:00:00', 'a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3'),
    -- Collar model: 2 versions
    (4, 1, 15000000, 'catpart',    'obsolete',  '2024-02-12 10:00:00', 'b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4'),
    (4, 2, 16200000, 'catpart',    'released',  '2024-06-10 10:00:00', 'c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5'),
    -- Yoke model: 1 version
    (5, 1, 22000000, 'catpart',    'released',  '2024-02-15 10:00:00', 'd5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6'),
    -- Cryostat model: 2 versions
    (6, 1, 28000000, 'catproduct', 'obsolete',  '2024-03-01 10:00:00', 'e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7'),
    (6, 2, 30000000, 'catproduct', 'released',  '2024-06-15 10:00:00', 'f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2b3c4d5e6f7a2'),
    -- Helium Vessel model: 2 versions
    (7, 1, 12000000, 'catpart',    'in_review', '2024-03-05 10:00:00', 'a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4'),
    (7, 2, 13500000, 'catpart',    'in_work',   '2024-08-01 10:00:00', 'b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5'),
    -- SPS Extraction model: 2 versions
    (8, 1, 38000000, 'catproduct', 'obsolete',  '2023-08-15 10:00:00', 'c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6'),
    (8, 2, 41000000, 'catproduct', 'released',  '2024-02-01 10:00:00', 'd6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7'),
    -- Septum model: 2 versions
    (9, 1, 25000000, 'catproduct', 'obsolete',  '2023-09-01 10:00:00', 'e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8'),
    (9, 2, 27000000, 'catproduct', 'released',  '2023-12-01 10:00:00', 'f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3b4c5d6e7f8a3'),
    -- Kicker model: 1 version
    (10, 1, 18000000, 'catproduct', 'released', '2023-09-15 10:00:00', 'a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5'),
    -- LINAC4 RFQ Assembly model: 3 versions
    (11, 1, 15000000, 'sldprt',    'obsolete',  '2021-10-01 10:00:00', 'b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6'),
    (11, 2, 16500000, 'sldprt',    'obsolete',  '2022-03-01 10:00:00', 'c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7'),
    (11, 3, 17200000, 'step',      'released',  '2022-08-01 10:00:00', 'd7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8'),
    -- RFQ Module model: 2 versions
    (12, 1, 8000000,  'sldprt',    'obsolete',  '2021-10-15 10:00:00', 'e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9'),
    (12, 2, 8800000,  'sldprt',    'released',  '2022-04-01 10:00:00', 'f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4b5c6d7e8f9a4'),
    -- RFQ Vane model: 1 version
    (13, 1, 5500000,  'sldprt',    'released',  '2021-11-01 10:00:00', 'a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6'),
    -- RFQ Body model: 2 versions
    (14, 1, 9200000,  'sldprt',    'obsolete',  '2021-11-15 10:00:00', 'b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7'),
    (14, 2, 9800000,  'step',      'released',  '2022-05-01 10:00:00', 'c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8'),
    -- Interconnection model: 2 versions
    (15, 1, 14000000, 'catproduct', 'in_work',  '2024-04-01 10:00:00', 'd8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9'),
    (15, 2, 15500000, 'catproduct', 'in_work',  '2024-09-01 10:00:00', 'e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0a5b6c7d8e9f0');
