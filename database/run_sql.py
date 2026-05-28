from database.postgresql import connect_db

def execute_sql_file(file_path):
    conn = connect_db()
    cursor = conn.cursor()

    try:
        with open(file_path, 'r') as file:
            sql = file.read()

        for statement in sql.split(";"):
            stmt = statement.strip()
            if stmt:
                cursor.execute(stmt)

        conn.commit()
        print(f"Executed: {file_path}")

    except Exception as e:
        conn.rollback()
        print(f"Error executing {file_path}: {e}")

    finally:
        cursor.close()
        conn.close()