-- Вставка данных в таблицу countries
INSERT INTO schema1.countries (country_name) VALUES
    ('Россия'),
    ('Казахстан'),
    ('Белоруссия');

-- Вставка данных в таблицу locations
INSERT INTO schema1.locations (location_id, street_addres, postal_code, city, country_id) VALUES
    (1000, 'Невский проспект, 1', '190000', 'Санкт-Петербург', 1),
    (1001, 'Тверская ул., 10', '125009', 'Москва', 1),
    (1002, 'Проспект Достык, 5', '050000', 'Алматы', 2),
    (1003, 'Пр-т Независимости, 20', '220000', 'Минск', 3);

-- Вставка данных в таблицу departments
INSERT INTO schema1.departments (department_id, department_name, manager_id, location_id) VALUES
    (10, 'Инженерный', 101, 1000),
    (20, 'Аналитика', 102, 1001),
    (30, 'Поддержка', 103, 1002);

-- Вставка данных в таблицу jobs
INSERT INTO schema1.jobs (job_id, job_title, min_salary, max_salary) VALUES
    ('SWE1', 'Software Engineer I', 7500, 20000),
    ('DS1', 'Data Scientist I', 8000, 22000),
    ('SUP1', 'Support Specialist', 7500, 15000),
    ('MGR1', 'Team Lead', 15000, 25000);

-- Вставка данных в таблицу employees
INSERT INTO schema1.employees (
    employee_id, first_name, last_name, email, phone_number,
    hire_date, job_id, salary, department_id
) VALUES
    (101, 'Алексей', 'Иванов', 'a.ivanov@example.com', '8(900)111-2233', '2023-03-15', 'MGR1', 22000, 10),
    (102, 'Мария', 'Петрова', 'm.petrova@example.com', '8(901)222-3344', '2023-05-20', 'MGR1', 23000, 20),
    (103, 'Дмитрий', 'Сидоров', 'd.sidorov@example.com', '8(902)333-4455', '2024-01-10', 'MGR1', 20000, 30),
    (104, 'Екатерина', 'Кузнецова', 'e.kuznetsova@example.com', '8(903)444-5566', '2024-02-01', 'SWE1', 18000, 10),
    (105, 'Артём', 'Волков', 'a.volkov@example.com', NULL, '2024-06-12', 'DS1', 20000, 20),
    (106, 'Ольга', 'Морозова', 'o.morozova@example.com', '8(904)555-6677', '2025-01-05', 'SUP1', 12000, 30);

-- Вставка данных в таблицу job_history
-- Пример: сотрудник 104 работал в отделе поддержки до перевода в инженерный
INSERT INTO schema1.job_history (employee_id, start_date, end_date, job_id, department_id, salary) VALUES
    (104, '2023-09-01', '2024-01-31', 'SUP1', 30, 10000),
    (105, '2023-11-01', '2024-06-11', 'SWE1', 10, 16000);

-- Дополнительные данные для демонстрации JSON-функции
INSERT INTO schema1.locations (location_id, street_addres, postal_code, city, country_id) VALUES
    (1004, 'ул. Ленина, 15', '190000', 'Санкт-Петербург', 1);

INSERT INTO schema1.departments (department_id, department_name, manager_id, location_id) VALUES
    (40, 'QA', 107, 1004);

INSERT INTO schema1.employees (
    employee_id, first_name, last_name, email, phone_number,
    hire_date, job_id, salary, department_id
) VALUES
    (107, 'Игорь', 'Фёдоров', 'i.fedorov@example.com', '8(905)666-7788', '2024-03-10', 'MGR1', 21000, 40),
    (108, 'Анна', 'Лебедева', 'a.lebedeva@example.com', '8(906)777-8899', '2024-04-15', 'SWE1', 17000, 40);