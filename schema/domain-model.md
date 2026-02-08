# Domain Model: Engineering Data Management System

## Entity Relationship Diagram

```
┌──────────────┐         ┌──────────────────┐
│ installation │1───────*│     project      │
└──────────────┘         └──────────────────┘
                                │1
                                │
                                *
                         ┌──────────────┐
                         │   document   │
                         └──────────────┘
                                │1
                                │
                                *
                    ┌────────────────────┐
                    │  document_version  │
                    └────────────────────┘

┌──────────────┐    ┌───────────────────┐    ┌──────────────────┐
│  department  │1──*│   staff_member    │*──*│     project      │
└──────────────┘    └───────────────────┘    └──────────────────┘
                           │                   (via project_member)
                           │authored/approved
                           ▼
                    ┌────────────────────┐
                    │  document_version  │
                    └────────────────────┘

┌──────────────┐
│     part     │◄─── self-referential (parent_part_id)
│  (BOM tree)  │
└──────────────┘
       │1
       │
       *
┌──────────────────┐
│    cad_model     │
└──────────────────┘
       │1
       *
┌──────────────────┐
│cad_model_version │
└──────────────────┘

part *────* document  (via part_document)
```

## Entity Definitions

### installation

Major accelerator or facility (e.g., "LHC", "SPS", "LINAC4").

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| code | VARCHAR(20) | UNIQUE NOT NULL |
| name | VARCHAR(200) | NOT NULL |
| description | TEXT | |
| commissioning_year | INTEGER | |
| status | VARCHAR(20) | CHECK: 'operational', 'construction', 'decommissioned' |

### department

Organizational unit (e.g., "BE-RF", "TE-MSC").

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| code | VARCHAR(20) | UNIQUE NOT NULL |
| name | VARCHAR(200) | NOT NULL |
| group_leader | VARCHAR(200) | |

### staff_member

Engineers, physicists, technicians.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| employee_number | VARCHAR(20) | UNIQUE NOT NULL |
| first_name | VARCHAR(100) | NOT NULL |
| last_name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(200) | UNIQUE NOT NULL |
| department_id | INTEGER | FK -> department(id) |
| role | VARCHAR(50) | |
| hire_date | DATE | |

Roles: 'engineer', 'physicist', 'technician', 'designer', 'manager'

### project

An engineering project scoped to an installation.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| code | VARCHAR(50) | UNIQUE NOT NULL |
| name | VARCHAR(300) | NOT NULL |
| installation_id | INTEGER | FK -> installation(id) |
| start_date | DATE | |
| end_date | DATE | CHECK: NULL or > start_date |
| status | VARCHAR(20) | CHECK: 'planning', 'active', 'completed', 'cancelled' |
| budget_chf | NUMERIC(15,2) | |

### project_member

Many-to-many: staff assigned to projects with a role.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| project_id | INTEGER | FK -> project(id) |
| staff_id | INTEGER | FK -> staff_member(id) |
| role_in_project | VARCHAR(50) | |
| joined_date | DATE | |

UNIQUE(project_id, staff_id)

Roles: 'lead', 'engineer', 'reviewer', 'designer'

### document

A logical engineering document (specification, drawing, report, ECR).

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| document_number | VARCHAR(50) | UNIQUE NOT NULL |
| title | VARCHAR(500) | NOT NULL |
| doc_type | VARCHAR(50) | NOT NULL |
| project_id | INTEGER | FK -> project(id) |
| created_by | INTEGER | FK -> staff_member(id) |
| created_at | TIMESTAMP | DEFAULT NOW() |
| visibility | VARCHAR(20) | DEFAULT 'internal' |

Types: 'specification', 'drawing', 'report', 'ecr', 'manual', 'test_report'
Visibility: 'public', 'internal', 'restricted', 'sensitive'

### document_version

Immutable version snapshots with lifecycle status.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| document_id | INTEGER | FK -> document(id) |
| version_number | INTEGER | NOT NULL |
| status | VARCHAR(20) | NOT NULL |
| file_size_bytes | BIGINT | |
| file_format | VARCHAR(20) | |
| authored_by | INTEGER | FK -> staff_member(id) |
| reviewed_by | INTEGER | FK -> staff_member(id), nullable |
| created_at | TIMESTAMP | DEFAULT NOW() |
| released_at | TIMESTAMP | nullable |
| change_summary | TEXT | |

UNIQUE(document_id, version_number)

Statuses: 'in_work', 'in_review', 'approved', 'released', 'obsolete'
Formats: 'pdf', 'docx', 'xlsx', 'step', 'catia'

### part

A part or assembly in the Bill of Materials. Self-referential for hierarchy.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| part_number | VARCHAR(50) | UNIQUE NOT NULL |
| name | VARCHAR(300) | NOT NULL |
| part_type | VARCHAR(30) | NOT NULL |
| parent_part_id | INTEGER | FK -> part(id), nullable (NULL = top-level) |
| installation_id | INTEGER | FK -> installation(id) |
| quantity | INTEGER | DEFAULT 1 |
| unit_weight_kg | NUMERIC(10,3) | |
| material | VARCHAR(100) | |
| status | VARCHAR(20) | |

Types: 'assembly', 'sub_assembly', 'component', 'raw_material'
Status: 'design', 'prototype', 'production', 'obsolete'

### part_document

Junction table: parts linked to their documentation.

| Column | Type | Constraints |
|--------|------|-------------|
| part_id | INTEGER | FK -> part(id) |
| document_id | INTEGER | FK -> document(id) |
| link_type | VARCHAR(30) | |

PRIMARY KEY(part_id, document_id)

Link types: 'specification', 'drawing', 'test_report'

### cad_model

A CAD model associated with a part.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| part_id | INTEGER | FK -> part(id) |
| model_name | VARCHAR(300) | NOT NULL |
| cad_tool | VARCHAR(50) | |
| created_by | INTEGER | FK -> staff_member(id) |
| created_at | TIMESTAMP | DEFAULT NOW() |

CAD tools: 'catia_v5', 'catia_v6', 'solidworks', 'inventor'

### cad_model_version

Versions of CAD models.

| Column | Type | Constraints |
|--------|------|-------------|
| id | SERIAL | PRIMARY KEY |
| cad_model_id | INTEGER | FK -> cad_model(id) |
| version_number | INTEGER | NOT NULL |
| file_size_bytes | BIGINT | |
| file_format | VARCHAR(20) | |
| status | VARCHAR(20) | |
| created_at | TIMESTAMP | DEFAULT NOW() |
| checksum_sha256 | VARCHAR(64) | |

UNIQUE(cad_model_id, version_number)

Formats: 'catpart', 'catproduct', 'sldprt', 'step', 'iges'
Statuses: 'in_work', 'in_review', 'released', 'obsolete'

## Key Relationships Summary

| Relationship | Type | Meaning |
|-------------|------|---------|
| installation -> project | 1:N | An installation has many projects |
| department -> staff_member | 1:N | A department has many staff |
| project <-> staff_member | M:N via project_member | Staff work on projects |
| project -> document | 1:N | Documents belong to a project |
| document -> document_version | 1:N | Documents have many versions |
| staff_member -> document | 1:N (created_by) | Staff author documents |
| staff_member -> document_version | 1:N (authored_by, reviewed_by) | Staff author/review versions |
| part -> part (self) | self-referential 1:N | Assemblies contain sub-parts |
| part -> installation | N:1 | Parts belong to an installation |
| part <-> document | M:N via part_document | Parts have linked documents |
| part -> cad_model | 1:N | A part can have CAD models |
| cad_model -> cad_model_version | 1:N | CAD models have versions |

## BOM Tree Example

```
LHC-DIP-ASM-001 (LHC Main Dipole Assembly)            [assembly, depth 1]
├── LHC-DIP-COLD-001 (Cold Mass Sub-Assembly)          [sub_assembly, depth 2]
│   ├── LHC-DIP-COIL-001 (Superconducting Coil)       [component, depth 3]
│   ├── LHC-DIP-COLLAR-001 (Coil Collar)              [component, depth 3]
│   └── LHC-DIP-YOKE-001 (Iron Yoke Lamination)       [component, depth 3]
├── LHC-DIP-CRYO-001 (Cryostat Sub-Assembly)           [sub_assembly, depth 2]
│   ├── LHC-DIP-HVESS-001 (Helium Vessel)             [component, depth 3]
│   ├── LHC-DIP-THSH-001 (Thermal Shield)             [component, depth 3]
│   └── LHC-DIP-VAC-001 (Vacuum Vessel)               [component, depth 3]
└── LHC-DIP-CONN-001 (Interconnection Sub-Assembly)    [sub_assembly, depth 2]
    ├── LHC-DIP-BUS-001 (Busbar)                       [component, depth 3]
    └── LHC-DIP-BELLOW-001 (Compensation Bellows)      [component, depth 3]
```
