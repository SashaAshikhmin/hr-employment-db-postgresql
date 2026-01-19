-- Создание домена
create domain schema1.phone_number_domain as varchar(20)
check (value is null or value ~ '^8\([0-9]{3}\)[0-9]{3}-[0-9]{4}$');

create table schema1.employees (
    employee_id int primary key,
    first_name varchar(20),
    last_name varchar(25) not null,
    email varchar(25) not null,
    phone_number varchar(20) constraint phone_check check (phone_number is null or phone_number ~ '8\([0-9]{3}\)[0-9]{3}-[0-9]{4}'),
    hire_date date not null constraint hdata_check check (hire_date <= current_date),
    job_id varchar(10) not null,
    salary decimal(8,2),
    manager_id decimal(6,0),
    department_id decimal(4,0),
    
    constraint fk_emp_jobs foreign key (job_id) references schema1.jobs(job_id)
        on delete cascade on update restrict deferrable initially immediate,
    
    constraint fk_emp_dep foreign key (department_id, manager_id)
        references schema1.departments(department_id, manager_id)
);

-- Упрощение внешнего ключа и удаление manager_id
alter table schema1.departments drop constraint pk_departments cascade;
alter table schema1.departments add constraint pk_departments primary key (department_id);

alter table schema1.employees drop constraint fk_emp_dep;
alter table schema1.employees add constraint fk_emp_dep foreign key (department_id) references schema1.departments(department_id);

alter table schema1.employees drop column manager_id;

-- Обновление FK для job_id
alter table schema1.employees drop constraint fk_emp_jobs;
alter table schema1.employees add constraint fk_emp_jobs
    foreign key (job_id) references schema1.jobs(job_id)
    on delete restrict on update cascade deferrable initially immediate;

-- Применение домена к phone_number
alter table schema1.employees alter column phone_number type schema1.phone_number_domain;