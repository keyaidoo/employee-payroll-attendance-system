insert into departments(department_name) values ('IT'), ('Finance'),('HR');
insert into employees(first_name, last_name, hire_date, department_id) values
('John', 'Mensah', '2022-01-10', 1), ('Ama', 'Boateng', '2023-03-14',2), ('Kwesi', 'Owusu', '2021-11-05',1),
('Esi', 'Mensima', '2022-05-20',3);
insert into salaries(employee_id, amount, pay_date) values(1, 3500.00, '2024-10-30'), (2, 4200.00, '2024-10-30'),
(3, 3000.00, '2024-10-30'), (4, 2800.00, '2024-01-30');
insert into attendance( employee_id, attendace_date, status) values(1, '2024-10-01', 'Present'),(1, '2024-10-02', 'Absent'),
(1, '2024-10-03', 'Present'), (2, '2024-10-01', 'Present'), (2, '2024-10-02', 'Present'), (2, '2024-10-03', 'Absent'),
(3, '2024-10-01', 'Absent'), (3, '2024-10-02', 'Present'), (3, '2024-10-03', 'Present'), (4, '2024-10-01', 'Present'),
(4, '2024-10-02', 'Present'), (4, '2024-10-03', 'Present');
