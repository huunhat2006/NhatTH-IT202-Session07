CREATE DATABASE IF NOT EXISTS b4;
USE b4;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (name, email) VALUES
('Nguyễn Văn A', 'vana@gmail.com'),
('Trần Thị B', 'thib@gmail.com'),
('Lê Văn C', 'vanc@gmail.com'),
('Phạm Minh D', 'minhd@gmail.com'),
('Hoàng Anh E', 'anhe@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-01', 500000),
(1, '2024-01-02', 1200000),
(2, '2024-01-03', 2500000),
(4, '2024-01-04', 800000),
(4, '2024-01-05', 3000000),
(4, '2024-01-06', 450000),
(5, '2024-01-07', 1500000);

SELECT 
    name,
    (SELECT COUNT(*) FROM orders WHERE orders.customer_id = customers.id) AS total_orders
FROM customers;