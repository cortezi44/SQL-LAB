# Лабораторна робота №3 — Company

## Фізична модель бази даних

Визначено таблиці, типи даних, первинні та зовнішні ключі.

![Фізична модель](company_Lab3.png)

## Зв’язки (N:1)

- `employee.department_id` → `department.department_id`
- `employee.manager_id` → `employee.employee_id`
- `orders.employee_id` → `employee.employee_id`
- `orders.product_id` → `product.product_id`
- `orders.customer_id` → `customer.customer_id`

## Особливості

Для phone_number використано BIGINT замість INT(12), оскільки 12 цифр не поміщаються в INT. Назву genger збережено за методичкою. building_no і discount допускають NULL.

SQL-скрипт для MySQL 8.0.16+: [company.sql](company.sql). Діаграма підготовлена програмно, не експортована з DBDesigner.

## Висновок

Розроблено фізичну модель бази даних та SQL-скрипт створення таблиць і зв’язків.
