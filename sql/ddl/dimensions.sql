CREATE TABLE IF NOT EXISTS payroll_schema.dim_employee (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    middle_init TEXT,
    agency_start_date DATE
);

CREATE TABLE IF NOT EXISTS payroll_schema.dim_agency (
    agency_id SERIAL PRIMARY KEY,
    agency_name TEXT
);

CREATE TABLE IF NOT EXISTS payroll_schema.dim_location (
    location_id SERIAL PRIMARY KEY,
    borough TEXT
);

CREATE TABLE IF NOT EXISTS payroll_schema.dim_title (
    title_id SERIAL PRIMARY KEY,
    title_description TEXT
);

CREATE TABLE IF NOT EXISTS payroll_schema.dim_date (
    date_id SERIAL PRIMARY KEY,
    fiscal_year INT
);

CREATE TABLE IF NOT EXISTS payroll_schema.dim_pay_basis (
    pay_basis_id SERIAL PRIMARY KEY,
    pay_basis TEXT
);