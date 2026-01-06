CREATE DATABASE IF NOT EXISTS b1;
USE b1;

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
('Nguyễn Văn A', 'a@gmail.com'),
('Trần Thị B', 'b@gmail.com'),
('Lê Văn C', 'c@gmail.com'),
('Phạm Minh D', 'd@gmail.com'),
('Hoàng Anh E', 'e@gmail.com'),
('Lý Thu F', 'f@gmail.com'),
('Vũ Đức G', 'g@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-01', 500000),
(1, '2024-01-02', 300000),
(2, '2024-01-03', 1500000),
(4, '2024-01-04', 2000000),
(4, '2024-01-05', 100000),
(5, '2024-01-06', 750000),
(7, '2024-01-07', 1200000);

SELECT * FROM customers
WHERE id IN (SELECT DISTINCT customer_id FROM orders);