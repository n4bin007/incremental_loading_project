TRUNCATE TABLE payroll_schema.fact_payroll RESTART IDENTITY CASCADE;

TRUNCATE TABLE payroll_schema.dim_employee RESTART IDENTITY CASCADE;
TRUNCATE TABLE payroll_schema.dim_agency RESTART IDENTITY CASCADE;
TRUNCATE TABLE payroll_schema.dim_location RESTART IDENTITY CASCADE;
TRUNCATE TABLE payroll_schema.dim_title RESTART IDENTITY CASCADE;
TRUNCATE TABLE payroll_schema.dim_date RESTART IDENTITY CASCADE;
TRUNCATE TABLE payroll_schema.dim_pay_basis RESTART IDENTITY CASCADE;

TRUNCATE TABLE payroll_schema.stg_payroll;