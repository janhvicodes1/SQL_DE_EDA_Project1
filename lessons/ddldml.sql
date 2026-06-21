-- .read lessons/ddldml.sql
USE data_jobs;

DROP DATABASE jobs_mart;

CREATE DATABASE IF NOT EXISTS jobs_mart;

SHOW DATABASES;

SELECT
  *
FROM
  information_schema.schemata;

USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

--DROP SCHEMA staging;
CREATE TABLE IF NOT EXISTS staging.preferred_roles(role_id INTEGER PRIMARY KEY, role_name VARCHAR);

SELECT
  *
FROM
  information_schema.tables
WHERE
  table_catalog = 'jobs_mart';

--DROP TABLE main.preferred_roles;
INSERT INTO
  staging.preferred_roles(role_id, role_name)
VALUES
  (1, 'Data Engineer');

SELECT
  *
FROM
  staging.preferred_roles;

INSERT INTO
  staging.preferred_roles(role_id, role_name)
VALUES
  (2, 'Senior Data Engineer'),
  (3, 'Software Engineer');

ALTER TABLE
  staging.preferred_roles
ADD
  COLUMN preferred_role BOOLEAN;

UPDATE
  staging.preferred_roles
SET
  preferred_role = TRUE
WHERE
  role_id = 1
  OR role_id = 2;

UPDATE
  staging.preferred_roles
SET
  preferred_role = FALSE
WHERE
  role_id = 3;

--ALTER TABLE staging.priority_roles
--DROP COLUMN priority_level;
ALTER TABLE
  staging.preferred_roles RENAME TO priority_roles;

SELECT
  *
FROM
  staging.priority_roles;

ALTER TABLE
  staging.priority_roles RENAME COLUMN preferred_role TO priority_level;

ALTER TABLE
  staging.priority_roles
ALTER COLUMN
  priority_level TYPE INTEGER;

UPDATE
  staging.priority_roles
SET
  priority_level = 3
WHERE
  role_id = 3;

UPDATE
  staging.priority_roles
SET
  priority_level = 1
WHERE
  role_id = 1
  OR role_id = 2;