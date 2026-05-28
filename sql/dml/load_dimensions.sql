-- Employee Dimension
INSERT INTO payroll_schema.dim_employee (
    first_name,
    last_name,
    middle_init
)

SELECT DISTINCT
    first_name,
    last_name,
    mid_init

FROM payroll_schema.stg_payroll s

WHERE NOT EXISTS (

    SELECT 1
    FROM payroll_schema.dim_employee d

    WHERE d.first_name = s.first_name
    AND d.last_name = s.last_name
    AND d.middle_init = s.mid_init

);

-- Agency Dimension
INSERT INTO payroll_schema.dim_agency (agency_name)
SELECT DISTINCT
    agency_name
FROM payroll_schema.stg_payroll s
WHERE NOT EXISTS (
    SELECT 1
    FROM payroll_schema.dim_agency d
    WHERE d.agency_name = s.agency_name
);

-- Location Dimension
INSERT INTO payroll_schema.dim_location (borough)

SELECT DISTINCT
    work_location_borough

FROM payroll_schema.stg_payroll s

WHERE NOT EXISTS (

    SELECT 1
    FROM payroll_schema.dim_location d
    WHERE d.borough = s.work_location_borough

);

-- Title Dimension
INSERT INTO payroll_schema.dim_title (title_description)
SELECT DISTINCT
    title_description
FROM payroll_schema.stg_payroll s
WHERE NOT EXISTS (
    SELECT 1
    FROM payroll_schema.dim_title d
    WHERE d.title_description = s.title_description
);

-- Date Dimension
INSERT INTO payroll_schema.dim_date (
    fiscal_year
)
SELECT DISTINCT
    fiscal_year
FROM payroll_schema.stg_payroll s
WHERE NOT EXISTS (
    SELECT 1
    FROM payroll_schema.dim_date d
    WHERE d.fiscal_year = s.fiscal_year
);

-- Pay Basis Dimension
INSERT INTO payroll_schema.dim_pay_basis (pay_basis)

SELECT DISTINCT
    pay_basis

FROM payroll_schema.stg_payroll s

WHERE NOT EXISTS (

    SELECT 1
    FROM payroll_schema.dim_pay_basis d
    WHERE d.pay_basis = s.pay_basis

);