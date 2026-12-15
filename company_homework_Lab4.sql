USE company;

-- Домашнє завдання 1
SELECT * FROM customer ORDER BY last_name ASC;

-- Домашнє завдання 2
SELECT DISTINCT manufacture FROM product ORDER BY manufacture ASC;

-- Домашнє завдання 3
SELECT product_name, manufacture, category, product_type, price FROM product WHERE manufacture = 'DELL' ORDER BY product_name ASC;

-- Домашнє завдання 4
SELECT first_name, last_name, genger, birth_date, phone_number FROM customer WHERE genger = 'F' AND birth_date BETWEEN '1990-01-01' AND '2000-12-31' ORDER BY last_name ASC;

-- Домашнє завдання 5
SELECT * FROM product WHERE category = 'NOTEBOOK' AND amount > 0 AND (UPPER(product_description) LIKE '%512GB%' OR UPPER(product_description) LIKE '%512SSD%' OR UPPER(product_description) LIKE '%512 GB%');

-- Домашнє завдання 6
SELECT * FROM product WHERE category IN ('NOTEBOOK','Desktops') AND amount > 0 AND ((UPPER(product_description) LIKE '%512GB%' OR UPPER(product_description) LIKE '%512SSD%' OR UPPER(product_description) LIKE '%512 GB%') OR (UPPER(product_description) LIKE '%1TB%' OR UPPER(product_description) LIKE '%1 TB%'));

-- Домашнє завдання 7
SELECT * FROM invoice WHERE customer_id IS NULL;
