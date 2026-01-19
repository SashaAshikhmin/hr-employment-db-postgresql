-- locations → countries
alter table schema1.locations 
add constraint fk_locations foreign key (country_id) references schema1.countries(country_id);

-- employees → jobs
alter table schema1.employees add constraint fk_emp_jobs
    foreign key (job_id) references schema1.jobs(job_id)
    on delete restrict on update cascade deferrable initially immediate;

-- employees → departments
alter table schema1.employees add constraint fk_emp_dep
    foreign key (department_id) references schema1.departments(department_id)
    on delete set null on update set null;

-- job_history → employees, jobs, departments
alter table schema1.job_history
    add constraint fk_job_hist_emp_id foreign key (employee_id) references schema1.employees(employee_id) on update cascade on delete set null,
    add constraint fk_job_hist_job_id foreign key (job_id) references schema1.jobs(job_id) on update cascade on delete set null,
    add constraint fk_job_hist_dep_id foreign key (department_id) references schema1.departments(department_id) on update cascade on delete set null;