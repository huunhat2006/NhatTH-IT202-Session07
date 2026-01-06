CREATE DATABASE IF NOT EXISTS b5;
USE b5;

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
('Hoàng Anh E', 'e@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-01', 1000000),
(1, '2024-01-02', 2000000),
(2, '2024-01-03', 5000000),
(3, '2024-01-04', 1500000),
(4, '2024-01-05', 8000000),
(5, '2024-01-06', 2000000),
(4, '2024-01-07', 3000000);

SELECT name 
FROM customers 
WHERE id = (
    SELECT customer_id 
    FROM orders 
    GROUP BY customer_id 
    HAVING SUM(total_amount) = (
        SELECT MAX(total_spent) 
        FROM (
            SELECT SUM(total_amount) AS total_spent 
            FROM orders 
            GROUP BY customer_id
        ) AS customer_totals
    )
);