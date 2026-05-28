from database.run_sql import execute_sql_file

def load_dimensions():
    execute_sql_file("sql/dml/load_dimensions.sql")

def load_fact():
    execute_sql_file("sql/dml/load_fact.sql")

def truncate_staging():
    execute_sql_file("sql/dml/truncate_staging.sql")