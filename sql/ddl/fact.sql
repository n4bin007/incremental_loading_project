CREATE TABLE IF NOT EXISTS payroll_schema.fact_payroll (
    payroll_id SERIAL PRIMARY KEY,

    employee_id INT REFERENCES payroll_schema.dim_employee(employee_id),
    agency_id INT REFERENCES payroll_schema.dim_agency(agency_id),
    location_id INT REFERENCES payroll_schema.dim_location(location_id),
    title_id INT REFERENCES payroll_schema.dim_title(title_id),
    date_id INT REFERENCES payroll_schema.dim_date(date_id),
    pay_basis_id INT REFERENCES payroll_schema.dim_pay_basis(pay_basis_id),

    base_salary NUMERIC,
    regular_hours FLOAT,
    regular_gross_paid NUMERIC,
    ot_hours FLOAT,
    total_ot_paid NUMERIC,
    total_other_pay NUMERIC
);