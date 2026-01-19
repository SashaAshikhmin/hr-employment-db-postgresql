create table schema1.locations (
    location_id numeric(4,0) not null,
    street_addres character varying(40),
    postal_code character varying(6),
    city character varying(30),
    country_id int
);

-- Первоначальный составной PK
alter table schema1.locations add constraint pk_locations primary key (location_id, country_id);

-- Ограничение: только цифры в postal_code
alter table schema1.locations add constraint code_check check (postal_code ~ '^[0-9]*$');

-- Внешний ключ
alter table schema1.locations 
add constraint fk_locations foreign key (country_id) references schema1.countries(country_id);

-- Упрощение PK
alter table schema1.locations drop constraint pk_locations;
alter table schema1.locations add constraint pk_locations primary key (location_id);