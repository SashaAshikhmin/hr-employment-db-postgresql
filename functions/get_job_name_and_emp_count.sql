create or replace function schema1.get_job_name_and_emp_count(input_id text)
returns table (job_name text, emp_count int)
as $$
    select j.job_title as job_name, count(e.employee_id) as emp_count
    from schema1.jobs j 
    left join schema1.employees e on j.job_id = e.job_id
    where j.job_id = input_id
    group by j.job_id;
$$ language sql;