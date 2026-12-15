USE company;

-- Завдання 4.1
SELECT * FROM employee;

-- Завдання 4.2
SELECT employee_id, user_name, first_name, last_name, position FROM employee;

-- Завдання 4.3
SELECT employee_id, user_name, first_name, last_name, position FROM employee ORDER BY employee_id LIMIT 7;

-- Завдання 4.4
SELECT DISTINCT position FROM employee;

-- Завдання 4.5
SELECT DISTINCT position FROM employee ORDER BY position ASC;
SELECT DISTINCT position FROM employee ORDER BY position DESC;

-- Завдання 4.6
SELECT employee_id, user_name, first_name, last_name, position, employment_date FROM employee WHERE position = 'Seller' ORDER BY employment_date ASC;

-- Завдання 4.7
SELECT employee_id, user_name, first_name, last_name, position, employment_date FROM employee WHERE (position = 'Seller' OR position = 'Consultant') AND employment_date > '2013-01-01' ORDER BY employment_date DESC;

-- Завдання 4.8
SELECT first_name, last_name, position, employment_date FROM employee WHERE (position LIKE 'Seller' OR position IN ('Consultant','Senior Consultant')) AND employment_date > '2013-01-01' ORDER BY employment_date DESC;

-- Завдання 4.9
SELECT employee_id, first_name, last_name, position, manager_id, department_id FROM employee WHERE manager_id IS NULL OR department_id IS NOT NULL ORDER BY manager_id ASC;

-- Завдання 4.10
SELECT first_name, last_name, position, employment_date, bonus FROM employee WHERE bonus IS NOT NULL AND employment_date BETWEEN '2016-01-01' AND '2016-12-31' ORDER BY last_name ASC;

-- Завдання 4.11
SELECT first_name, last_name, position, CASE WHEN position = 'Senior Consultant' THEN 'Can Sales, Consulting and Lead' WHEN position = 'Consultant' THEN 'Can Sales and Consulting' WHEN position = 'Assistant Consultant' THEN 'Can only Consulting' WHEN position = 'Seller' THEN 'Can only Sale' ELSE 'Service Roles' END AS `Relation to Customer` FROM employee ORDER BY last_name;

-- Завдання 4.12
SELECT last_name AS `Last Name`, first_name AS `First Name`, position AS `Title`, employment_date AS `Hire Date` FROM employee;
