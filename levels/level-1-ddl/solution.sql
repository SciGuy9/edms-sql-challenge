-- Level 1: Schema Creation
-- Run this file to create all 11 tables for the PLM EDMS database.
-- Tables are created in dependency order.

-- 1. installation
CREATE TABLE installation (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    commissioning_year INTEGER,
    status VARCHAR(20) CHECK (status IN ('operational', 'construction', 'decommissioned'))
);

-- 2. department
CREATE TABLE department (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    group_leader VARCHAR(200)
);

-- 3. staff_member
CREATE TABLE staff_member (
    id SERIAL PRIMARY KEY,
    employee_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES department(id),
    role VARCHAR(50),
    hire_date DATE
);

-- 4. project
CREATE TABLE project (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(300) NOT NULL,
    installation_id INTEGER REFERENCES installation(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) CHECK (status IN ('planning', 'active', 'completed', 'cancelled')),
    budget_chf NUMERIC(15,2),
    CHECK (end_date IS NULL OR end_date > start_date)
);

-- 5. project_member
CREATE TABLE project_member (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project(id),
    staff_id INTEGER REFERENCES staff_member(id),
    role_in_project VARCHAR(50),
    joined_date DATE,
    UNIQUE (project_id, staff_id)
);

-- 6. document
CREATE TABLE document (
    id SERIAL PRIMARY KEY,
    document_number VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    doc_type VARCHAR(50) NOT NULL,
    project_id INTEGER REFERENCES project(id),
    created_by INTEGER REFERENCES staff_member(id),
    created_at TIMESTAMP DEFAULT NOW(),
    visibility VARCHAR(20) DEFAULT 'internal'
);

-- 7. document_version
CREATE TABLE document_version (
    id SERIAL PRIMARY KEY,
    document_id INTEGER REFERENCES document(id),
    version_number INTEGER NOT NULL,
    status VARCHAR(20) NOT NULL,
    file_size_bytes BIGINT,
    file_format VARCHAR(20),
    authored_by INTEGER REFERENCES staff_member(id),
    reviewed_by INTEGER REFERENCES staff_member(id),
    created_at TIMESTAMP DEFAULT NOW(),
    released_at TIMESTAMP,
    change_summary TEXT,
    UNIQUE (document_id, version_number)
);

-- 8. part (self-referential)
CREATE TABLE part (
    id SERIAL PRIMARY KEY,
    part_number VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(300) NOT NULL,
    part_type VARCHAR(30) NOT NULL,
    parent_part_id INTEGER REFERENCES part(id),
    installation_id INTEGER REFERENCES installation(id),
    quantity INTEGER DEFAULT 1,
    unit_weight_kg NUMERIC(10,3),
    material VARCHAR(100),
    status VARCHAR(20)
);

-- 9. part_document (junction table)
CREATE TABLE part_document (
    part_id INTEGER REFERENCES part(id),
    document_id INTEGER REFERENCES document(id),
    link_type VARCHAR(30),
    PRIMARY KEY (part_id, document_id)
);

-- 10. cad_model
CREATE TABLE cad_model (
    id SERIAL PRIMARY KEY,
    part_id INTEGER REFERENCES part(id),
    model_name VARCHAR(300) NOT NULL,
    cad_tool VARCHAR(50),
    created_by INTEGER REFERENCES staff_member(id),
    created_at TIMESTAMP DEFAULT NOW()
);

-- 11. cad_model_version
CREATE TABLE cad_model_version (
    id SERIAL PRIMARY KEY,
    cad_model_id INTEGER REFERENCES cad_model(id),
    version_number INTEGER NOT NULL,
    file_size_bytes BIGINT,
    file_format VARCHAR(20),
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT NOW(),
    checksum_sha256 VARCHAR(64),
    UNIQUE (cad_model_id, version_number)
);
