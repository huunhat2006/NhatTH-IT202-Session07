CREATE DATABASE IF NOT EXISTS b2;
USE b2;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO products (name, price) VALUES
('iPhone 15', 22000000),
('Samsung S23', 18000000),
('AirPods Pro', 5000000),
('MacBook Air', 25000000),
('iPad Pro', 20000000),
('Chuột Magic', 2000000),
('Bàn phím cơ', 1500000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(2, 3, 2),
(3, 1, 1),
(4, 5, 1),
(5, 6, 3);

SELECT * FROM products
WHERE id IN (SELECT product_id FROM order_items);