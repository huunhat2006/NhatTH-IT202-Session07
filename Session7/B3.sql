CREATE DATABASE IF NOT EXISTS b3;
USE b3;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-01', 500000),
(2, '2024-01-02', 1500000),
(3, '2024-01-03', 2000000),
(4, '2024-01-04', 4500000),
(5, '2024-01-05', 800000),
(6, '2024-01-06', 3200000),
(7, '2024-01-07', 1100000);

SELECT * FROM orders
WHERE total_amount > (SELECT AVG(total_amount) FROM orders);