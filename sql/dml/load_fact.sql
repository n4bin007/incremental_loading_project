INSERT INTO payroll_schema.fact_payroll (
    employee_id,
    agency_id,
    location_id,
    title_id,
    date_id,
    pay_basis_id,
    base_salary,
    regular_hours,
    regular_gross_paid,
    ot_hours,
    total_ot_paid,
    total_other_pay
)

SELECT
    e.employee_id,
    a.agency_id,
    l.location_id,
    t.title_id,
    d.date_id,
    pb.pay_basis_id,

    CAST(s.base_salary AS NUMERIC),
    s.regular_hours,
    CAST(s.regular_gross_paid AS NUMERIC),
    s.ot_hours,
    CAST(s.total_ot_paid AS NUMERIC),
    CAST(s.total_other_pay AS NUMERIC)

FROM payroll_schema.stg_payroll s

JOIN payroll_schema.dim_employee e
    ON s.first_name = e.first_name
    AND s.last_name = e.last_name
    AND COALESCE(s.mid_init, 'NA') = e.middle_init

JOIN payroll_schema.dim_agency a
    ON s.agency_name = a.agency_name

JOIN payroll_schema.dim_location l
    ON s.work_location_borough = l.borough

JOIN payroll_schema.dim_title t
    ON s.title_description = t.title_description

JOIN payroll_schema.dim_date d
    ON s.fiscal_year = d.fiscal_year

JOIN payroll_schema.dim_pay_basis pb
    ON s.pay_basis = pb.pay_basis

WHERE NOT EXISTS (

    SELECT 1

    FROM payroll_schema.fact_payroll f

    WHERE
        f.employee_id = e.employee_id
        AND f.agency_id = a.agency_id
        AND f.location_id = l.location_id
        AND f.title_id = t.title_id
        AND f.date_id = d.date_id

);