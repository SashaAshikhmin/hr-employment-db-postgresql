create or replace function schema1.get_deps_emp_from_city(p_city text)
returns json 
as $$
declare
    answer json;
    count_deps int;
begin
    select count(*) into count_deps
    from schema1.departments d 
    join schema1.locations l on d.location_id = l.location_id 
    where l.city = p_city;

    if count_deps = 0 then
        return json_build_object(
            'город', p_city,
            'сообщение', 'в городе ' || p_city || 'нет подразделений'
        );
    end if;
    
    select json_build_object(
        'город', p_city,
        'подразделения', json_agg(
            json_build_object(
                'название', d.department_name,
                'сотрудники', (select json_agg(e.first_name || ' ' || e.last_name)
                               from schema1.employees e 
                               where e.department_id = d.department_id)
            )
        )
    ) into answer
    from schema1.departments d 
    join schema1.locations l on d.location_id = l.location_id
    where l.city = p_city;
    
    return answer;
end;
$$ language plpgsql;