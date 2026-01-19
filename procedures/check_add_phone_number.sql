create or replace procedure schema1.check_add_phone_number(p_emp_id int, p_number text)
as $$
declare 
    emp_exists boolean;
    emp_phones text;
begin
    select phone_number into emp_phones
    from schema1.employees where employee_id = p_emp_id;
    
    select exists(select 1 from schema1.employees where employee_id = p_emp_id)
    into emp_exists;

    if not emp_exists then
        raise exception 'Сотрудник с идентификатором % отсутствует', p_emp_id;
    end if;
    
    if p_number = emp_phones then
        raise notice 'Номер телефона % уже зарегистрирован для сотрудника %', p_number, p_emp_id;
    else
        update schema1.employees
        set phone_number = p_number
        where employee_id = p_emp_id;
        raise notice 'Телефон % успешно добавлен для сотрудника %', p_number, p_emp_id;
    end if;
end;
$$ language plpgsql;