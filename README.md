# SQL Challenge: Particle Physics Lab Engineering Data Management

A progressive SQL challenge themed around the Engineering Data Management System (EDMS) of a particle physics laboratory. You are the new database engineer for the lab's PLM (Product Lifecycle Management) section, responsible for managing millions of engineering documents, product definitions, and CAD models across a large accelerator complex.

## Prerequisites

- Docker and Docker Compose
- A SQL client (`psql`, DBeaver, or any PostgreSQL-compatible client)

## Setup

Start the PostgreSQL database:

```bash
docker compose up -d
```

Connect to the database:

```bash
psql -h localhost -U engineer -d plm_edms
# password: accelerator
```

To stop and reset the database:

```bash
docker compose down -v   # -v removes the data volume for a fresh start
docker compose up -d
```

## Domain

You will build and query a database that manages:

- **Installations** — Major accelerator facilities (LHC, SPS, LINAC4, etc.)
- **Departments and Staff** — Organizational units and their engineers, physicists, and technicians
- **Projects** — Engineering projects scoped to installations
- **Documents** — Engineering specifications, drawings, reports with versioned lifecycle
- **Parts** — A Bill of Materials (BOM) hierarchy: assemblies contain sub-assemblies contain components
- **CAD Models** — 3D models linked to parts, also versioned

See [schema/domain-model.md](schema/domain-model.md) for the full entity definitions and relationship diagram.

## Challenge Levels

Each level builds on the previous. Work through them in order. Every level has:

- `instructions.md` — Tasks, narrative context, hints, and worked examples
- `solution.sql` — Reference solutions (try the tasks yourself first!)
- `verify.sql` — Queries to check your work

| Level | Title | SQL Concepts |
|-------|-------|-------------|
| [1](levels/level-1-ddl/) | Building the Accelerator Blueprint | CREATE TABLE, PK, FK, UNIQUE, CHECK, self-referential FK |
| [2](levels/level-2-seed/) | First Particles in the Machine | INSERT, multi-row INSERT, RETURNING, FK ordering |
| [3](levels/level-3-queries/) | Beam Commissioning — First Queries | SELECT, WHERE, JOINs (inner, left, self), ORDER BY |
| [4](levels/level-4-aggregation/) | Data Analysis for the Annual Review | COUNT, SUM, AVG, GROUP BY, HAVING, subqueries |
| [5](levels/level-5-cte/) | Tracing the Assembly Tree | WITH, WITH RECURSIVE, tree traversal, path building |
| [6](levels/level-6-window/) | Performance Metrics for the Technical Board | ROW_NUMBER, RANK, LAG/LEAD, SUM OVER, PARTITION BY |
| [7](levels/level-7-optimization/) | High Luminosity Upgrade — Scaling to Millions | EXPLAIN, B-tree/composite/partial indexes, pg_stat views |

## How to Use This Challenge

1. Read the `instructions.md` for the current level
2. Write your SQL in a scratch file or directly in `psql`
3. Run `verify.sql` to check your answers
4. Compare with `solution.sql` only after attempting the tasks yourself
5. Move to the next level

## Quick Reference

```
\dt              -- list all tables
\d table_name    -- describe a table (columns, types, constraints)
\di              -- list all indexes
\x               -- toggle expanded display
\timing          -- toggle query timing
```
