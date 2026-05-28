UPDATE payroll_schema.stg_payroll
SET
    base_salary = REPLACE(REPLACE(base_salary, '$', ''), ',', ''),
    regular_gross_paid = REPLACE(REPLACE(regular_gross_paid, '$', ''), ',', ''),
    total_ot_paid = REPLACE(REPLACE(total_ot_paid, '$', ''), ',', ''),
    total_other_pay = REPLACE(REPLACE(total_other_pay, '$', ''), ',', ''),

    mid_init = COALESCE(mid_init, 'NA'),
    work_location_borough = UPPER(TRIM(COALESCE(work_location_borough, 'UNKNOWN'))),

    agency_name = UPPER(TRIM(agency_name)),
    title_description = UPPER(TRIM(title_description)),
    pay_basis = UPPER(TRIM(pay_basis)),
    leave_status = UPPER(TRIM(leave_status));