-- FULL ORCHESTRATION

--STEP 1: DW - Create star schema tables
.read ./01_create_tables_dw.sql

--STEP 2: DW - Load data from CSV files into tables
.read ./02_load_schema_dw.sql

--STEP 3: DM - Create flat mart
.read ./03_create_flat_mart.sql

--STEP 4: DM - Create skills demand mart
.read ./04_create_skills_mart.sql

--STEP 5: DM - Create Priority Mart
.read ./05_create_priority_mart.sql

--STEP 6: DM - Update Priority Mart
.read ./06_update_priority_mart.sql