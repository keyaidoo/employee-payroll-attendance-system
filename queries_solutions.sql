use payroll_db;
/* 1. Show all records from the attendance table. */
SELECT 
    *
FROM
    attendance;

/* 2. Show all records from the departments table. */
SELECT 
    *
FROM
    departments;

/* 3. Show all records from the employees table. */
SELECT 
    *
FROM
    employees;

/* 4. Show all records from the salaries table. */
SELECT 
    *
FROM
    salaries;
    
  /* 5. Show only first_name, last_name, hire_date. */  
SELECT 
    first_name, last_name, hire_date
FROM
    employees;
    
   /* 6. Show employees hired after January,1 2022. */ 
SELECT 
    *
FROM
    employees
WHERE
    hire_date > '2022-01-01';
    
    /* 7. Employees whose salary is greater than 3000. */
SELECT 
    e.first_name, e.last_name, s.amount
FROM
    employees AS e
        JOIN
    salaries AS s ON e.employee_id = s.employee_id
WHERE
    s.amount > 3000;
   
   /* 8. Employees ordered by hire_date from oldest to newest. */
SELECT 
    *
FROM
    employees
ORDER BY hire_date ASC;

/* 9. Employees who belong to departments. */
SELECT 
    e.first_name, e.last_name, d.department_name
FROM
    employees AS e
        INNER JOIN
    departments AS d ON e.department_id = d.department_id;
    
   /* 10. Employees hired in the last two years. */ 
SELECT 
    *
FROM
    employees
WHERE
    hire_date >= DATE_SUB(CURDATE(), INTERVAL 2 YEAR);
    
    /* 11. FInding the average salary. */         
SELECT 
    AVG(amount)
FROM
    salaries;
    
/* 12. Employees with salary greater than company average. */
SELECT 
    e.first_name, e.last_name, s.amount
FROM
    employees AS e
        JOIN
    salaries AS s ON e.employee_id = s.employee_id
WHERE
    s.amount > (SELECT 
            AVG(amount)
        FROM
            salaries);
            
  /* 13. Employee full name + salary amount. */ 
SELECT 
    e.first_name, e.last_name, s.amount
FROM
    employees AS e
        JOIN
    salaries AS s ON e.employee_id = s.employee_id;
   
   /* 14. Full name + department name + salary amount. */
SELECT 
    e.first_name, e.last_name, d.department_name, s.amount
FROM
    employees AS e
        JOIN
    departments AS d ON e.department_id = d.department_id
        JOIN
    salaries AS s ON e.employee_id = s.employees;
    
    /* 15. Attendance + employee full names. */
SELECT 
    e.first_name,
    e.last_name,
    a.attendance_id,
    a.attendance_date,
    a.status
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
ORDER BY attendance_date;
   
   ALTER TABLE attendance RENAME COLUMN attendace_date To attendance_date;/* Correcting error spelling in name */ 
 
 /* 16. Count employees in each department. */
SELECT 
    COUNT(e.first_name) AS total_persons, d.department_name
FROM
    employees AS e
        LEFT JOIN
    departments AS d ON e.department_id = d.department_id
GROUP BY department_name;

/* 17. For each employee, count Present days. */
SELECT 
    e.first_name, e.last_name, COUNT(a.status) AS present_days
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
WHERE
    a.status = 'Present'
GROUP BY e.employee_id;

/* 18. For each employee, count Absent days. */
SELECT 
    e.first_name, e.last_name, COUNT(a.status) AS absent_days
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
WHERE
    a.status = 'Absent'
GROUP BY e.employee_id;

/* 19. Total salary expense. */
SELECT 
    SUM(amount) AS total_expenses
FROM
    salaries;
    
   /* 20. Highest Salary. */ 
SELECT 
    MAX(amount)
FROM
    salaries;
    
    /* 21. Employee with highest salary. */
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS Full_name,
    MAX(amount) AS highest_pay
FROM
    salaries s
        JOIN
    employees AS e ON e.employee_id = s.employee_id
GROUP BY e.employee_id
ORDER BY highest_pay DESC
LIMIT 1;

/* 22. Employees who were absent more than once. */
SELECT 
    e.first_name, last_name, COUNT(a.status) AS absent_count
FROM
    employees AS e
        JOIN
    attendance AS a ON a.employee_id = e.employee_id
WHERE
    a.status = 'Absent'
GROUP BY e.employee_id
HAVING COUNT(a.status) > 1;

/* 23. Employees with the most present days. */
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    COUNT(*) AS present_days
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
WHERE
    a.status = 'Present'
GROUP BY e.employee_id
ORDER BY present_days DESC
LIMIT 1;

/* 24. Employees with the most absent days. */
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    COUNT(*) AS absent_days
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
WHERE
    a.status = 'Absent'
GROUP BY e.employee_id
ORDER BY absent_days DESC
LIMIT 1;

/* 25. Total salary paid per department. */
SELECT 
    d.department_name, SUM(s.amount)
FROM
    employees AS e
        JOIN
    departments AS d ON e.department_id = d.department_id
        JOIN
    salaries AS s ON e.employee_id = s.employee_id
GROUP BY department_name;

/* 26. Total attendance records per employee. */
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    COUNT(*) AS total_attendance
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
GROUP BY e.employee_id;

/* 27. Employees absent on a specific date(example: 2024-10-02). */
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS full_name
FROM
    employees AS e
        JOIN
    attendance AS a ON e.employee_id = a.employee_id
WHERE
    a.status = 'Absent'
        AND a.attendance_date = '2024-10-02';
    
    /* 28. Each employee's total salary (net_salary). */
SELECT 
    CONCAT(first_name, ' ', last_name) AS full_name,
    SUM(s.amount) AS net_salary
FROM
    employees AS e
        JOIN
    salaries AS s ON e.employee_id = s.employee_id
GROUP BY e.employee_id;

/* 29. Average salary per department. */
SELECT 
    d.department_name, AVG(s.amount) avg_salary
FROM
    salaries AS s
        JOIN
    employees AS e ON e.employee_id = s.employee_id
        JOIN
    departments AS d ON d.department_id = e.department_id
GROUP BY d.department_name;

/* 30. Employees with salary above company average. */
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    s.amount
FROM
    employees AS e
        JOIN
    salaries AS s ON e.employee_id = s.employee_id
WHERE
    s.amount > (SELECT 
            AVG(amount)
        FROM
            salaries);

/* 31. Attendance percentage for each employee. */
SELECT 
    e.first_name,
    e.last_name,
    (SUM(CASE
        WHEN a.status = 'Present' THEN 1
        ELSE 0
    END) / COUNT(*)) * 100 AS attendance_percentage
FROM
    attendance AS a
        JOIN
    employees AS e ON e.employee_id = a.employee_id
GROUP BY e.employee_id;
         
           

    