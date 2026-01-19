create or replace function array_valid_to_patter(f_array text[], pattern text)
returns boolean
as $$
declare 
    current_value text;
begin
    if array_length(f_array, 1) is null then
        return true;
    end if;
    
    foreach current_value in array f_array loop
        if current_value !~ pattern then
            return false;
        end if;
    end loop;
    return true;
end;
$$ language plpgsql;