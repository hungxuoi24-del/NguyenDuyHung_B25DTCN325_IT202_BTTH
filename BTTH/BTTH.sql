CREATE DATABASE BTTH;
USE BTTH;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Order_Details(
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price_at_purchase DECIMAL(10,2), 
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Users(full_name, email) 
VALUES
('An', 'an@gmail.com'),
('Bình', 'binh@gmail.com'),
('Cường', 'cuong@gmail.com'),
('Dũng', 'dung@gmail.com'),
('Hà', 'ha@gmail.com');

INSERT INTO Categories(category_name) 
VALUES
('Electronics'),
('Clothes'),
('Food');

INSERT INTO Products(product_name, price, category_id) 
VALUES
('Laptop', 1500, 1),
('Phone', 800, 1),
('T-shirt', 20, 2),
('Shoes', 50, 2),
('Pizza', 10, 3);

INSERT INTO Orders(user_id, order_date) 
VALUES
(1, '2026-04-01'),
(2, '2026-04-02'),
(1, '2026-04-03'),
(3, '2026-04-04'),
(4, '2026-04-05');

INSERT INTO Order_Details(order_id, product_id, quantity, price_at_purchase) 
VALUES
(1, 1, 1, 1500),
(1, 3, 2, 20),
(2, 2, 1, 800),
(3, 1, 1, 1500),
(3, 5, 3, 10),
(4, 4, 2, 50),
(5, 2, 1, 800);

-- 1
SELECT o.order_id, o.order_date, u.full_name, SUM(od.quantity * od.price_at_purchase) AS total_money
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY o.order_id;

-- 2
SELECT p.*
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
WHERE c.category_name = 'Electronics';

-- 3
SELECT user_id, full_name, email
FROM Users;

-- 4
SELECT SUM(quantity * price_at_purchase) AS total_system_money
FROM Order_Details;

-- 5
SELECT p.product_id, p.product_name, SUM(od.quantity) AS total_quantity
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_id;

-- 6
SELECT p.product_id, p.product_name, SUM(od.quantity) AS total_quantity
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_id
ORDER BY total_quantity DESC
LIMIT 1;

-- 7
SELECT o.order_id, u.full_name,
SUM(od.quantity * od.price_at_purchase) AS total_money,
SUM(od.quantity) AS total_items
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY o.order_id;

-- 8
SELECT *
FROM Products
WHERE product_id NOT IN (
    SELECT product_id FROM Order_Details
);

-- 9
SELECT u.user_id, u.full_name, COUNT(o.order_id) AS total_orders
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id;

-- 10
SELECT *
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

-- 12
SELECT o.order_id, SUM(od.quantity * od.price_at_purchase) AS total_money
FROM Orders o
JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY o.order_id
ORDER BY total_money DESC
LIMIT 1;

-- 13
SELECT c.category_name, SUM(od.quantity * od.price_at_purchase) AS revenue
FROM Categories c
JOIN Products p ON c.category_id = p.category_id
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY c.category_id
ORDER BY revenue DESC
LIMIT 1;

-- 14
SELECT p.product_id, p.product_name, SUM(od.quantity) AS total_quantity
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_id
ORDER BY total_quantity DESC, p.product_id ASC
LIMIT 3;

-- 15
SELECT *
FROM Users
WHERE user_id NOT IN (
    SELECT user_id FROM Orders
);