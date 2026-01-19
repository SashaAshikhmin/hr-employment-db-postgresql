create or replace procedure schema1.new_job(
    input_job_id varchar,
    input_job_title varchar,
    input_min_salary numeric default 7500,
    input_max_salary numeric default null
)
as $$
    insert into schema1.jobs (job_id, job_title, min_salary, max_salary)
    values (input_job_id, input_job_title, input_min_salary, input_max_salary);
$$ language sql;