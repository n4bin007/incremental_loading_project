from database.postgresql import connect_db

def load_raw_data():
    conn = connect_db()
    cursor = conn.cursor()

    file_path = "data/raw/Citywide_Payroll_Data__Fiscal_Year_.csv"

    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            cursor.copy_expert("""
    COPY payroll_schema.stg_payroll (
        fiscal_year,
        agency_name,
        last_name,
        first_name,
        mid_init,
        agency_start_date,
        work_location_borough,
        title_description,
        leave_status,
        base_salary,
        pay_basis,
        regular_hours,
        regular_gross_paid,
        ot_hours,
        total_ot_paid,
        total_other_pay
    )
    FROM STDIN
    WITH CSV HEADER
    DELIMITER ','
    QUOTE '"'
""", f)

        conn.commit()
        print("Data loaded successfully into staging table!")

    except Exception as e:
        print("Error loading data:", e)

    finally:
        cursor.close()
        conn.close()