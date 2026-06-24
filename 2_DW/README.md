# Data Warehouse & Mart Build: Production ETL Pipeline

A complete data engineering pipeline that loads raw CSV datasets into DuckDB, applies SQL transformations, designs a star schema data warehouse, and creates analytics-ready data marts for exploring job market trends.

![Data Pipeline Architecture](../images/1_2_Project2_Data_Pipeline.png)

## Executive Summary 

**Pipeline scope**: Developed an end-to-end data pipeline that transforms raw CSV data into a structured star schema warehouse and builds analytical data marts for insights

**Data modeling**: Created a star schema design consisting of fact tables, dimension tables, and bridge tables to handle relationships between entities

**Data engineering workflow (ETL)**: Implemented SQL-based data processing workflows for loading, transforming, and organizing data into a warehouse structure

**Mart architecture**: Built multiple analytical marts including flat marts and skill-based marts to support efficient analysis and reporting


## Problem and Context 

Raw job posting data is provided as CSV files, which are not structured for efficient analytical querying. To derive meaningful insights, the data needs to be transformed into a reliable warehouse structure.

Analysts need to answer questions such as:

- Which skills are currently in highest demand?
- How do hiring trends change across companies and locations?
- How do salary ranges differ across roles and required skills?

**Challenge:**  
The raw data requires a centralized data warehouse solution to create a consistent source of truth for analysis. Additionally, analytical data marts are needed to simplify frequent queries by organizing and pre-aggregating data for specific use cases.

**Solution:**  
Built an end-to-end data pipeline that loads raw CSV data into a DuckDB warehouse, transforms it into a star schema model with fact and dimension tables, and creates specialized analytical marts for use cases such as flat reporting, skill demand analysis, and role-based insights.

## Tech Stack

 **Database:** DuckDB (local OLAP database used for analytical workloads and SQL-based transformations)

 **Language:** SQL (used for database design, data loading, transformations, and analytical queries)

 **Data Model:** Star schema architecture consisting of fact tables, dimension tables, and bridge tables for structured analysis

 **Development Environment:** VS Code for SQL development and DuckDB CLI for executing pipeline workflows

 **Automation:** Master SQL build script to execute the complete warehouse creation and transformation workflow

 **Version Control:** Git/GitHub for managing SQL scripts, project changes, and pipeline version history

 **Source Data:** CSV datasets used as the raw data source for building the warehouse and analytical marts

## Pipeline Architecture

![Data Pipeline Architecture](../images/1_2_Project2_Data_Pipeline.png)

The pipeline processes raw job posting CSV data, loads it into a structured DuckDB data warehouse, transforms the data into a normalized star schema model, and creates specialized analytical data marts. These warehouse layers provide optimized datasets for analysis and can be consumed by BI and analytics tools such as Excel, Power BI, Tableau, and Python.

### Data Warehouse

The data warehouse implements a star schema with the following tables:

- `company_dim`
- `skills_dim`
- `job_postings_fact`
- `skills_job_dim`

![Data Warehouse Schema](../images/1_2_Data_Warehouse.png)

**SQL Files:**

- [`01_create_tables_dw.sql`](./01_create_tables_dw.sql) – Defines the star schema with 4 core tables  
- [`02_load_schema_dw.sql`](./02_load_schema_dw.sql) – Extracts CSV files from GCS and loads data into warehouse tables  

 **Purpose:**  
Star schema serving as the single source of truth for analytical queries.

**Grain:**  
One row per job posting in the fact table (`job_postings_fact`).

### Flat Mart 

Denormalized table with all dimensions for ad-hoc queries.

![Flat Mart Schema](../images/1_2_Flat_Mart.png)

- **SQL File:**
  - [`03_create_flat_mart.sql`](./03_create_flat_mart.sql) – Builds a denormalized table with all dimensions joined

- **Purpose:**  
  Denormalized table designed for quick ad-hoc queries

- **Grain:**  
  One row per job posting with all dimensions joined

### Skills Mart 

Time-series skill demand analysis with additive measures.

![Skills Mart Schema](../images/1_2_Skills_Mart.png)

- **SQL File:**
  - [`04_create_skills_mart.sql`](./04_create_skills_mart.sql) – Builds a time-series skill demand mart

- **Purpose:**  
  Enables time-series analysis of skill demand trends over time using additive measures

- **Grain:**  
  `skill_id + month_start_date + job_title_short`

- **Key Features:**  
  All measures are additive (counts/sums) to support safe re-aggregation

### Priority Mart

Priority role tracking with incremental updates using MERGE operations.

![Priority Mart Schema](../images/1_2_Priority_Mart.png)

- **SQL Files:**
  -[`05_create_priority_mart.sql`](./05_create_priority_mart.sql)– Initial build of priority roles and job snapshot mart
  -[`06_update_priority_mart.sql`](./06_update_priority_mart.sql) – Incremental update workflow using `MERGE` (upsert pattern)

- **Purpose:**  
  Tracks priority roles and job snapshots with incremental update capabilities

- **Grain:**  
  One row per job posting with priority level assignment

- **Key Features:**  
  Uses `MERGE` operations for incremental updates, demonstrating upsert patterns with combined `INSERT`, `UPDATE`, and `DELETE` operations in a single statement

## Data Engineering Skills Demonstrated 


### ETL / ELT Pipeline Development

- **Data Ingestion:** Loaded raw CSV datasets from Google Cloud Storage using DuckDB's `httpfs` extension
- **Data Transformation:** Applied data cleaning, normalization, type conversions (`CAST`, `DATE_TRUNC`), and filtering logic during transformation workflows
- **Data Loading:** Built repeatable warehouse loading processes using structured table creation and replacement patterns
- **Incremental Processing:** Implemented `MERGE` operations to support upsert workflows with `INSERT`, `UPDATE`, and `DELETE` handling
- **Pipeline Orchestration:** Created a master SQL execution script (`build_dw_marts.sql`) to automate the complete warehouse build process

---

### Dimensional Modeling

- **Star Schema Architecture:** Designed a warehouse model with fact tables (`job_postings_fact`) connected to dimension tables (`company_dim`, `skills_dim`)
- **Bridge Tables:** Implemented bridge tables (`skills_job_dim`, `bridge_company_location`, `bridge_job_title`) to manage many-to-many relationships
- **Grain Definition:** Defined appropriate data granularity for analytical models (skill + month, company + title + location + month)
- **Additive Measures:** Created metrics using counts and aggregations that support flexible analysis and re-aggregation
- **Surrogate Keys:** Applied sequential key generation techniques using CTE-based transformations where required

---

### Advanced SQL Techniques

- **DDL Operations:** Used SQL schema management commands including `CREATE TABLE`, `CREATE SCHEMA`, and table management operations
- **DML Operations:** Loaded and transformed data using `INSERT INTO ... SELECT` with explicit column mapping
- **MERGE Operations:** Built incremental update workflows using `MERGE INTO` with conditional logic:
  - `WHEN MATCHED`
  - `WHEN NOT MATCHED`
  - `WHEN NOT MATCHED BY SOURCE`
- **CTEs:** Used Common Table Expressions for simplifying complex transformations and creating reusable logic
- **Date Functions:** Applied functions such as `DATE_TRUNC('month')` and `EXTRACT(quarter)` for time-based analysis
- **String Processing:** Used functions like `STRING_AGG` and `REPLACE` for data formatting and cleaning
- **Conditional Logic:** Applied `CASE WHEN` statements to transform and aggregate boolean attributes such as remote roles, benefits, and requirements

---

### Data Quality & Production Practices

- **Idempotent Workflows:** Designed scripts to be safely rerun without creating duplicate or inconsistent results
- **Data Validation:** Added validation queries throughout the pipeline to verify data correctness and integrity
- **Schema Management:** Defined proper data types including `VARCHAR`, `INTEGER`, `DOUBLE`, `BOOLEAN`, and `TIMESTAMP`
- **Layered Architecture:** Organized analytical outputs into separate schemas (`flat_mart`, `skills_mart`, `priority_mart`, `company_mart`) for better maintainability
- **Pipeline Reliability:** Structured SQL execution flow with clear progress tracking and error visibility


