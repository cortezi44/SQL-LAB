USE company;

-- 5.1
SELECT m.employee_id AS `Manager ID`, m.last_name AS `Manager Last Name`, m.first_name AS `Manager First Name`, m.position AS `Manager Title`, m.employment_date AS `Manager Hire Date` FROM employee AS m WHERE m.position IN ('CEO','Manager');

-- 5.2
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, e.employment_date AS `Hire Date`, e.manager_id, m.employee_id AS `Manager ID`, m.last_name AS `Manager Last Name`, m.first_name AS `Manager First Name`, m.position AS `Manager Title`, m.employment_date AS `Manager Hire Date` FROM employee e LEFT JOIN employee m ON e.manager_id=m.employee_id;

-- 5.3
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, d.department_name AS `Department Name` FROM employee e, department d WHERE e.department_id=d.department_id;

-- 5.4
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, i.invoice_id AS `Invoice`, i.transaction_moment AS `Transaction moment` FROM employee e INNER JOIN invoice i ON e.employee_id=i.employee_id ORDER BY i.transaction_moment;

-- 5.5
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, i.invoice_id AS `Invoice`, i.transaction_moment AS `Transaction moment` FROM employee e NATURAL JOIN invoice i ORDER BY i.transaction_moment;

-- 5.6
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, i.invoice_id AS `Invoice`, i.transaction_moment AS `Transaction moment`, c.customer_id AS `Customer ID`, c.last_name AS `Customer Last Name`, c.first_name AS `Customer First Name` FROM employee e JOIN invoice i ON e.employee_id=i.employee_id JOIN customer c ON i.customer_id=c.customer_id ORDER BY i.transaction_moment;

-- 5.7
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, i.invoice_id AS `Invoice`, i.transaction_moment AS `Transaction moment`, c.customer_id AS `Customer ID`, c.last_name AS `Customer Last Name`, c.first_name AS `Customer First Name` FROM employee e JOIN invoice i ON e.employee_id=i.employee_id LEFT JOIN customer c ON i.customer_id=c.customer_id WHERE i.customer_id IS NULL ORDER BY i.transaction_moment;

-- 5.8
SELECT e.employee_id AS `Employee ID`, e.last_name AS `Employee Last Name`, e.first_name AS `Employee First Name`, e.position AS `Employee Title`, e.manager_id, e.department_id, m.employee_id AS `Manager ID`, m.last_name AS `Manager Last Name`, m.first_name AS `Manager First Name`, m.position AS `Manager Title`, m.employment_date AS `Manager Hire Date`, m.department_id AS `Manager Department ID`, d.department_id AS `Department ID`, d.department_name AS `Department Name`, d.city AS `Department City` FROM department d RIGHT JOIN employee e ON d.department_id=e.department_id LEFT JOIN employee m ON e.manager_id=m.employee_id;

-- 5.9
SELECT employee_id, first_name, last_name, position, 'Consulting' AS Responsibility FROM employee WHERE position LIKE '%Consultant%' UNION SELECT employee_id, first_name, last_name, position, 'Not Consulting' FROM employee WHERE position NOT LIKE '%Consultant%' ORDER BY last_name;
