-- Домен для телефона
create domain schema1.phone_number_domain as varchar(20)
check (value is null or value ~ '^8\([0-9]{3}\)[0-9]{3}-[0-9]{4}$');

-- countries
alter table schema1.countries add constraint name_check check (country_name in ('Россия', 'Индия', 'Китай', 'Бразилия', 'Казахстан', 'Киргизия', 'Белоруссия'));

-- locations
alter table schema1.locations add constraint code_check check (postal_code ~ '^[0-9]*$');

-- employees
alter table schema1.employees add constraint hdata_check check (hire_date <= current_date);

-- jobs
alter table schema1.jobs add constraint max_check check (max_salary <= 25000);