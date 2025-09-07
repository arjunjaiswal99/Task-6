-- Create database
CREATE DATABASE IF NOT EXISTS online_sales;
USE online_sales;

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    product_id VARCHAR(10)
);

-- Insert sample data
INSERT INTO orders (order_id, order_date, amount, product_id) VALUES
(101, '2023-01-05', 250, 'P01'),
(102, '2023-01-15', 300, 'P02'),
(103, '2023-02-10', 400, 'P03'),
(104, '2023-02-22', 500, 'P01'),
(105, '2023-03-03', 600, 'P04'),
(106, '2023-03-17', 700, 'P02'),
(107, '2023-04-08', 800, 'P03'),
(108, '2023-04-20', 900, 'P05'),
(109, '2023-05-11', 1000, 'P01'),
(110, '2023-05-25', 1200, 'P04'),
(111, '2023-06-05', 1500, 'P02'),
(112, '2023-06-15', 1800, 'P05');

SELECT 
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY order_year, order_month;

