USE company;

-- 1. JOIN
SELECT o.orders_id AS `Orders ID`, p.product_name AS `Product name`, p.category AS `Product category`, i.invoice_id AS `Invoice ID`, i.transaction_moment AS `Transaction moment`, c.last_name AS `Customer last name`, c.first_name AS `Customer first name` FROM orders o JOIN product p ON o.product_id=p.product_id JOIN invoice i ON o.invoice_id=i.invoice_id LEFT JOIN customer c ON i.customer_id=c.customer_id ORDER BY o.orders_id;

-- 1. Альтернативний спосіб
SELECT o.orders_id AS `Orders ID`, p.product_name AS `Product name`, p.category AS `Product category`, i.invoice_id AS `Invoice ID`, i.transaction_moment AS `Transaction moment`, c.last_name AS `Customer last name`, c.first_name AS `Customer first name` FROM orders o, product p, invoice i LEFT JOIN customer c ON i.customer_id=c.customer_id WHERE o.product_id=p.product_id AND o.invoice_id=i.invoice_id ORDER BY o.orders_id;

-- 2. Mercury
SELECT o.orders_id AS `Orders ID`, p.product_name AS `Product name`, p.category AS `Product category`, i.invoice_id AS `Invoice ID`, i.transaction_moment AS `Transaction moment`, c.last_name AS `Customer last name`, c.first_name AS `Customer first name`, e.first_name AS `Employee first name`, e.last_name AS `Employee last name` FROM orders o JOIN product p ON o.product_id=p.product_id JOIN invoice i ON o.invoice_id=i.invoice_id LEFT JOIN customer c ON i.customer_id=c.customer_id JOIN employee e ON i.employee_id=e.employee_id JOIN department d ON e.department_id=d.department_id WHERE d.department_name='Mercury' AND i.transaction_moment >= '2023-07-01' AND i.transaction_moment < '2023-10-02' ORDER BY o.orders_id;

-- 3. Повне зовнішнє об’єднання через UNION ALL
SELECT c.customer_id AS `Customer ID`, c.last_name AS `Last Name`, c.first_name AS `First Name`, i.invoice_id AS `Invoice ID`, i.transaction_moment AS `Transaction Moment` FROM customer c LEFT JOIN invoice i ON c.customer_id=i.customer_id UNION ALL SELECT c.customer_id AS `Customer ID`, c.last_name AS `Last Name`, c.first_name AS `First Name`, i.invoice_id AS `Invoice ID`, i.transaction_moment AS `Transaction Moment` FROM invoice i LEFT JOIN customer c ON c.customer_id=i.customer_id WHERE c.customer_id IS NULL ORDER BY `Invoice ID`;
