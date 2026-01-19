create table schema1.departments (
    department_id numeric(4,0) not null,
    department_name character varying(30) not null,
    manager_id numeric(6,0) not null,
    location_id numeric(4,0) default null::numeric,
    constraint pk_departments primary key (department_id, manager_id)
);

-- Изменения PK
alter table schema1.departments drop constraint pk_departments cascade;
alter table schema1.departments add constraint pk_departments primary key (department_id);