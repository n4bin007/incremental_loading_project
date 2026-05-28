from database.run_sql import execute_sql_file

def transform_data():
    execute_sql_file("sql/dml/clean_staging.sql")