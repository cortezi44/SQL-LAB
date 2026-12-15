# Лабораторна робота №2 — Company

## Мета роботи
Доповнити концептуальну ER-модель бази даних Company.

## Сутності, атрибути та зв’язки

На основі схеми з методичних матеріалів (с. 12–13) доповнено п’ять сутностей усіма заданими атрибутами. Первинні ключі підкреслено, необов’язкові атрибути позначено пунктиром.

department: department_id, department_name, city, street, building_no.

employee: employee_id, user_name, first_name, last_name, position, employment_date, department_id, manager_id, rate, bonus.

customer: customer_id, first_name, last_name, genger, birth_date, phone_number, email, discount.

product: product_id, product_name, product_description, category, manufacture, product_type, amount, price.

orders: orders_id, employee_id, product_id, customer_id, transaction_type, transaction_moment, amount.

Зв’язки: department – employee (1:N); employee – employee (керівник, 0..1:N); employee – orders (1:N); customer – orders (1:N); product – orders (1:N). Один запис продажу відповідає одному товару. Діаграма міститься у файлі Company.drawio.

Необов’язкові поля: building_no, discount, manager_id, bonus. Назви genger та manufacture залишено відповідно до завдання.

## ER-діаграма
[Company.drawio](Company.drawio) — відкрити в diagrams.net.
