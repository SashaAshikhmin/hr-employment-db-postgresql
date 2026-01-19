create or replace function schema1.get_departments_and_emp_count(input_city text)
returns table (department_name text, emp_count int)
as $$
    select d.department_name, count(e.employee_id) as emp_count
    from schema1.departments d 
    join schema1.locations l on d.location_id = l.location_id
    left join schema1.employees e on e.department_id = d.department_id
    where l.city = input_city
    group by d.department_id, d.department_name;
$$ language sql;