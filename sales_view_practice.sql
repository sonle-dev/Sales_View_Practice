CREATE DATABASE SalesViewDB;

CREATE SCHEMA IF NOT EXISTS sales;

SET search_path TO sales;

DROP VIEW IF EXISTS v_monthly_sales;
DROP VIEW IF EXISTS v_high_value_orders;
DROP VIEW IF EXISTS v_order_summary;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer;

CREATE TABLE customer
(
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL
);

CREATE TABLE orders
(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL
);


INSERT INTO customer
(
    full_name,
    email,
    phone
)
VALUES
    ('Nguyễn Văn A', 'nguyenvana@gmail.com', '0901111111'),
    ('Trần Thị B', 'tranthib@gmail.com', '0902222222'),
    ('Lê Văn C', 'levanc@gmail.com', '0903333333'),
    ('Phạm Thị D', 'phamthid@gmail.com', '0904444444'),
    ('Hoàng Văn E', 'hoangvane@gmail.com', '0905555555');


INSERT INTO orders
(
    customer_id,
    total_amount,
    order_date
)
VALUES
    (1, 850000,  '2025-01-05'),
    (1, 1500000, '2025-01-20'),
    (2, 2500000, '2025-02-10'),
    (3, 950000,  '2025-02-15'),
    (4, 3200000, '2025-03-01'),
    (5, 1200000, '2025-03-18'),
    (2, 700000,  '2025-03-25');


CREATE VIEW v_order_summary AS
SELECT
    c.full_name,
    o.total_amount,
    o.order_date
FROM customer AS c
         JOIN orders AS o
              ON c.customer_id = o.customer_id;

SELECT
    full_name,
    total_amount,
    order_date
FROM v_order_summary;

CREATE VIEW v_high_value_orders AS
SELECT
    order_id,
    customer_id,
    total_amount,
    order_date
FROM orders
WHERE total_amount >= 1000000;



SELECT
    order_id,
    customer_id,
    total_amount,
    order_date
FROM v_high_value_orders;




UPDATE v_high_value_orders
SET total_amount = 1800000
WHERE order_id = 2;



SELECT
    order_id,
    customer_id,
    total_amount,
    order_date
FROM v_high_value_orders
WHERE order_id = 2;

SELECT
    order_id,
    customer_id,
    total_amount,
    order_date
FROM orders
WHERE order_id = 2;


CREATE VIEW v_monthly_sales AS
SELECT
    EXTRACT(YEAR FROM order_date) AS sale_year,
    EXTRACT(MONTH FROM order_date) AS sale_month,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    sale_year,
    sale_month;


SELECT
    sale_year,
    sale_month,
    total_revenue
FROM v_monthly_sales;


DROP VIEW IF EXISTS v_order_summary;

CREATE VIEW v_order_summary AS
SELECT
    c.full_name,
    o.total_amount,
    o.order_date
FROM customer AS c
         JOIN orders AS o
              ON c.customer_id = o.customer_id;

SELECT
    full_name,
    total_amount,
    order_date
FROM v_order_summary;

SELECT
    order_id,
    customer_id,
    total_amount,
    order_date
FROM v_high_value_orders;

SELECT
    sale_year,
    sale_month,
    total_revenue
FROM v_monthly_sales;