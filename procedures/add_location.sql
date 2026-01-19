create or replace procedure schema1.add_location(p_addres_string text)
as $$
declare
    parts text[];
    input_loc_id int;
    input_street_addres text;
    input_postal_code text;
    input_city text;
    input_country_id int;
begin
    if p_addres_string is null or p_addres_string = '' then
        raise exception 'Строка не должна быть пустой';
    end if;
    
    parts := string_to_array(p_addres_string, ',');
    
    if array_length(parts, 1) != 5 then
        raise exception 'Проверьте формат строки';
    end if;
    
    input_loc_id := trim(parts[1])::int;
    input_street_addres := trim(parts[2]);
    input_postal_code := trim(parts[3]);
    input_city := trim(parts[4]);
    input_country_id := trim(parts[5])::int;
    
    begin 
        insert into schema1.locations values 
        (input_loc_id, input_street_addres, input_postal_code, input_city, input_country_id);
        raise notice 'Локация успешно добавлена';
    exception
        when unique_violation then
            raise exception 'Нарушение уникальности';
        when check_violation then
            raise exception 'Нарушение check ограничения';
        when foreign_key_violation then
            raise exception 'Нарушение ограничения внешнего ключа';
        when others then
            raise exception 'Другая ошибка при добавлении локации: %', sqlerrm;
    end;
end;
$$ language plpgsql;