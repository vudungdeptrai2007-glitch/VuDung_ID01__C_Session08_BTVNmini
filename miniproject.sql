CREATE DATABASE ShopDB;
USE ShopDB;

-- Customer
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender INT, -- 1: Nam, 0: Nu
    dob DATE
);

-- Category
CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- Product
CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price FLOAT,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

-- Order Detail
CREATE TABLE Order_Detail (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Customer
INSERT INTO Customer (full_name, email, gender, dob) VALUES
('Nguyen Van A', 'a@gmail.com', 1, '2003-01-01'),
('Tran Thi B', 'b@gmail.com', 0, '2005-02-02'),
('Le Van C', 'c@gmail.com', 1, '2002-03-03'),
('Pham Thi D', 'd@gmail.com', 0, '2004-04-04'),
('Hoang Van E', 'e@gmail.com', 1, '2001-05-05');

-- Category
INSERT INTO Category (category_name) VALUES
('Dien tu'),
('Thoi trang'),
('Do an'),
('Sach'),
('Gia dung');

-- Product
INSERT INTO Product (product_name, price, category_id) VALUES
('Iphone', 2000, 1),
('Laptop', 1500, 1),
('Ao', 50, 2),
('Quan', 60, 2),
('Banh', 10, 3);

-- Orders
INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2024-01-01'),
(2, '2024-02-01'),
(3, '2024-03-01'),
(1, '2024-04-01'),
(4, '2024-05-01');

-- Order Detail
INSERT INTO Order_Detail (order_id, product_id, quantity) VALUES
(1,1,1),
(1,3,2),
(2,2,1),
(3,4,3),
(4,1,1);

-- cập nhật giá
UPDATE Product
SET price = 1800
WHERE product_id = 1;

-- cập nhật email
UPDATE Customer
SET email = 'newemail@gmail.com'
WHERE customer_id = 1;

DELETE FROM Order_Detail
WHERE order_detail_id = 5;

SELECT full_name AS ten,
       email AS thu,
       CASE 
            WHEN gender = 1 THEN 'Nam'
            ELSE 'Nu'
       END AS gioi_tinh
FROM Customer;

SELECT full_name,
       YEAR(NOW()) - YEAR(dob) AS tuoi
FROM Customer
ORDER BY tuoi ASC
LIMIT 3;

SELECT o.order_id, c.full_name
FROM Orders o
INNER JOIN Customer c
ON o.customer_id = c.customer_id;

SELECT category_id, COUNT(*) AS so_luong
FROM Product
GROUP BY category_id
HAVING COUNT(*) >= 2;

SELECT *
FROM Product
WHERE price > (SELECT AVG(price) FROM Product);

SELECT *
FROM Customer
WHERE customer_id NOT IN (
    SELECT customer_id FROM Orders
);

SELECT category_id
FROM Product
WHERE category_id IN (
    SELECT p.category_id
    FROM Product p
    JOIN Order_Detail od ON p.product_id = od.product_id
    GROUP BY p.category_id
    HAVING SUM(p.price * od.quantity) > 
    (
        SELECT AVG(total)
        FROM (
            SELECT SUM(p2.price * od2.quantity) AS total
            FROM Product p2
            JOIN Order_Detail od2 ON p2.product_id = od2.product_id
            GROUP BY p2.category_id
        ) AS temp
    )
);

SELECT *
FROM Product p1
WHERE price = (
    SELECT MAX(p2.price)
    FROM Product p2
    WHERE p2.category_id = p1.category_id
);

SELECT full_name
FROM Customer
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE order_id IN (
        SELECT order_id
        FROM Order_Detail
        WHERE product_id IN (
            SELECT product_id
            FROM Product
            WHERE category_id = (
                SELECT category_id
                FROM Category
                WHERE category_name = 'Dien tu'
            )
        )
    )
);


