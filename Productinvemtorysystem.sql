CREATE DATABASE inventory_system;
USE inventory_system;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2),
    quantity INT DEFAULT 0,

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Furniture'),
('Clothing'),
('Books');

INSERT INTO products
(product_name, category_id, price, quantity)
VALUES
('Laptop', 1, 1200.00, 15),
('Keyboard', 1, 75.00, 30),
('Office Chair', 2, 250.00, 10),
('T-Shirt', 3, 25.00, 50),
('SQL Book', 4, 45.00, 20);

-- Show all products
SELECT * FROM products;

-- Show products with category names
SELECT
    products.product_name,
    categories.category_name,
    products.price,
    products.quantity
FROM products
JOIN categories
    ON products.category_id = categories.category_id;

-- Find products with low inventory
SELECT *
FROM products
WHERE quantity < 20;

-- Find products worth more than $100
SELECT *
FROM products
WHERE price > 100;

-- Calculate inventory value
SELECT
    product_name,
    price,
    quantity,
    price * quantity AS inventory_value
FROM products;

-- Total inventory value
SELECT
    SUM(price * quantity) AS total_inventory_value
FROM products;

-- Add 10 laptops
UPDATE products
SET quantity = quantity + 10
WHERE product_name = 'Laptop';
