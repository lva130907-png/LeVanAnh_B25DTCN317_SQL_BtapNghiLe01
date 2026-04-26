CREATE DATABASE BTTH1BTTH;
USE BTTH1BTTH;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(70) NOT NULL,
    phone VARCHAR(12) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL,
    customer_type ENUM('Normal','VIP') NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('completed','cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_id, full_name, phone, address, customer_type )
VALUES
		(1,'A','111','HN','VIP'),
		(2,'B','222','HN','VIP'),
		(3,'C','333','HN','Normal'),
		(4,'D','444','HN','Normal'),
		(5,'E','555','HN','Normal'),
		(6,'F','666','HN','Normal'),
		(7,'G','777','HN','Normal');
        
INSERT INTO products (product_id, product_name, category, price, stock )
VALUES
		(1,'P1','Cat1',100,10),
		(2,'P2','Cat1',200,5),
		(3,'P3','Cat1',150,0), 
		(4,'P4','Cat2',120,8),
		(5,'P5','Cat2',300,6),
		(6,'P6','Cat2',220,7),
		(7,'P7','Cat3',90,9),
		(8,'P8','Cat3',80,4),
		(9,'P9','Cat3',60,3),
		(10,'P10','Cat3',500,2);
        
INSERT INTO orders (order_id, customer_id, order_date, status) 
VALUES
		(1,1,'2024-01-01','completed'),
		(2,2,'2024-01-02','completed'),
		(3,3,'2024-01-03','cancelled'),
		(4,4,'2024-01-04','completed'),
		(5,1,'2024-01-05','completed');
        
INSERT INTO order_details (id, order_id, product_id, quantity, total_price)
VALUES
		(1,1,1,2,200),
		(2,1,2,1,200),
		(3,2,3,1,150),
		(4,2,4,2,240),
		(5,3,5,1,300),
		(6,3,6,1,220),
		(7,4,7,2,180),
		(8,4,8,1,80),
		(9,4,9,1,60),
		(10,5,1,1,100),
		(11,5,2,2,400),
		(12,5,3,1,150);
        
UPDATE products
SET stock = stock - 5
WHERE product_id = 1;