create extension if not exists btree_gist;

create table schema1.job_history (
    employee_id int,
    start_date date,
    end_date date,
    job_id varchar(10),
    department_id decimal(4,0),
    salary decimal(10,2),
    
    constraint fk_job_hist_emp_id foreign key (employee_id) references schema1.employees(employee_id)
        on update cascade on delete set null,
    
    constraint fk_job_hist_job_id foreign key (job_id) references schema1.jobs(job_id)
        on update cascade on delete set null,
    
    constraint fk_job_hist_dep_id foreign key (department_id) references schema1.departments(department_id)
        on update cascade on delete set null
);

-- Добавление исключающего ограничения
alter table schema1.job_history add constraint no_overlapping_jobs
    exclude using gist (employee_id WITH =, tsrange(start_date, end_date, '[)') WITH &&);