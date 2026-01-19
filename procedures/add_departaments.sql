create or replace procedure schema1.add_departaments(
    p_dep_id integer,
    p_dep_name text,
    p_mng_id integer,
    p_loc_id integer
)
as $$ 
begin
    if p_dep_id is null then
        raise exception 'Id департамента должен быть не null';
    end if;
    if p_dep_name is null then
        raise exception 'Имя департамента должно быть не null';
    end if;
    if p_mng_id is null then
        raise exception 'Id менеджера должен быть не null';
    end if;
    
    begin
        insert into schema1.departments
        values (p_dep_id, p_dep_name, p_mng_id, p_loc_id);
        raise notice 'Департамент "%" (id=%) успешно добавлен', p_dep_name, p_dep_id;
    exception
        when unique_violation then
            raise exception 'Нарушение уникальности';
        when check_violation then
            raise exception 'Нарушение check ограничения';
        when others then
            raise exception 'Другая ошибка при добавлении департамента: %', sqlerrm;
    end;
end;
$$ language plpgsql;