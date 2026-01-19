create table schema1.jobs (
    job_id varchar(10),
    job_title varchar(50) default '',
    min_salary numeric(10,2) default 8000,
    max_salary numeric(10,2) constraint max_check check (max_salary <= 25000),
    constraint pk_jobs primary key (job_id)
);

-- Изменение значения по умолчанию
alter table schema1.jobs alter column min_salary set default 7500;