-- cd 2_DW
--duckdb ../dw_marts.duckdb -c ".read build_marts.sql"

-- step 1: Create Star schema tables
.read 01_create_tables_dw.sql 


-- step 2: Load the data from CSV files into the tables
.read 02_load_schema_dw.sql 
