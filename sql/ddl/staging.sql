CREATE TABLE IF NOT EXISTS payroll_schema.stg_payroll (
    staging_id SERIAL PRIMARY KEY,
    fiscal_year INT,
    agency_name TEXT,
    last_name TEXT,
    first_name TEXT,
    mid_init TEXT,
    agency_start_date TEXT,
    work_location_borough TEXT,
    title_description TEXT,
    leave_status TEXT,
    base_salary TEXT,
    pay_basis TEXT,
    regular_hours FLOAT,
    regular_gross_paid TEXT,
    ot_hours FLOAT,
    total_ot_paid TEXT,
    total_other_pay TEXT
);