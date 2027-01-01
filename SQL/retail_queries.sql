-- 1. Create Database and Table
CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

DROP TABLE IF EXISTS sales_orders;

CREATE TABLE sales_orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10),
    customer_name VARCHAR(50),
    city VARCHAR(30),
    category VARCHAR(30),
    product_name VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10, 2),
    discount_pct DECIMAL(5, 2),
    total_sales DECIMAL(10, 2),
    order_type VARCHAR(20)
);

-- 2. Insert Cleaned Sales Records
INSERT INTO sales_orders VALUES
(1001, '2026-01-05', 'C01', 'Arjun Kumar', 'Chennai', 'Electronics', 'Wireless Mouse', 2, 800.00, 10.00, 1440.00, 'Standard'),
(1002, '2026-01-08', 'C02', 'Priya Sharma', 'Bangalore', 'Clothing', 'Cotton T-Shirt', 3, 500.00, 0.00, 1500.00, 'Standard'),
(1003, '2026-01-12', 'C03', 'Karthik Raja', 'Chennai', 'Groceries', 'Basmati Rice 5kg', 5, 650.00, 5.00, 3087.50, 'High Value'),
(1004, '2026-01-15', 'C04', 'Ananya Nair', 'Mumbai', 'Electronics', 'Bluetooth Speaker', 1, 2500.00, 15.00, 2125.00, 'Standard'),
(1005, '2026-02-02', 'C05', 'Vikram Singh', 'Delhi', 'Furniture', 'Office Chair', 1, 6000.00, 10.00, 5400.00, 'High Value'),
(1006, '2026-02-10', 'C01', 'Arjun Kumar', 'Chennai', 'Clothing', 'Denim Jeans', 2, 1500.00, 5.00, 2850.00, 'Standard'),
(1007, '2026-02-14', 'C06', 'Deepa Menon', 'Bangalore', 'Groceries', 'Olive Oil 1L', 4, 900.00, 0.00, 3600.00, 'High Value'),
(1008, '2026-02-20', 'C07', 'Rahul Verma', 'Hyderabad', 'Electronics', 'USB-C Hub', 2, 1200.00, 10.00, 2160.00, 'Standard'),
(1009, '2026-03-03', 'C08', 'Sneha Reddy', 'Hyderabad', 'Furniture', 'Study Table', 1, 4500.00, 5.00, 4275.00, 'High Value'),
(1010, '2026-03-11', 'C02', 'Priya Sharma', 'Bangalore', 'Electronics', 'Mechanical Keyboard', 1, 3500.00, 10.00, 3150.00, 'High Value'),
(1011, '2026-03-18', 'C09', 'Suresh Babu', 'Chennai', 'Groceries', 'Almonds 1kg', 3, 850.00, 0.00, 2550.00, 'Standard'),
(1012, '2026-03-25', 'C10', 'Meera Iyer', 'Mumbai', 'Clothing', 'Running Shoes', 1, 2800.00, 20.00, 2240.00, 'Standard'),
(1013, '2026-04-04', 'C03', 'Karthik Raja', 'Chennai', 'Electronics', 'Smart Watch', 1, 4000.00, 15.00, 3400.00, 'High Value'),
(1014, '2026-04-12', 'C11', 'Rohan Das', 'Delhi', 'Groceries', 'Organic Honey 500g', 6, 400.00, 5.00, 2280.00, 'Standard'),
(1015, '2026-04-19', 'C05', 'Vikram Singh', 'Delhi', 'Electronics', 'Webcam HD', 2, 1800.00, 10.00, 3240.00, 'High Value'),
(1016, '2026-05-01', 'C12', 'Kavitha S', 'Chennai', 'Furniture', 'Bookshelf', 1, 3200.00, 0.00, 3200.00, 'High Value'),
(1017, '2026-05-09', 'C06', 'Deepa Menon', 'Bangalore', 'Clothing', 'Winter Jacket', 1, 3000.00, 25.00, 2250.00, 'Standard'),
(1018, '2026-05-16', 'C08', 'Sneha Reddy', 'Hyderabad', 'Groceries', 'Green Tea Pack', 5, 300.00, 0.00, 1500.00, 'Standard'),
(1019, '2026-05-24', 'C10', 'Meera Iyer', 'Mumbai', 'Electronics', 'Power Bank 20000mAh', 2, 1600.00, 10.00, 2880.00, 'Standard'),
(1020, '2026-05-30', 'C01', 'Arjun Kumar', 'Chennai', 'Groceries', 'Coffee Powder 500g', 4, 450.00, 5.00, 1710.00, 'Standard');

-- 3. Business Analysis Queries

-- Q1: Total Revenue, Total Orders & Average Order Value
SELECT 
    COUNT(order_id) AS total_orders,
    SUM(total_sales) AS total_revenue,
    ROUND(AVG(total_sales), 2) AS avg_order_value
FROM sales_orders;

-- Q2: Revenue & Units Sold by Product Category
SELECT 
    category,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(total_sales) AS category_revenue
FROM sales_orders
GROUP BY category
ORDER BY category_revenue DESC;

-- Q3: Top Performing Cities (Revenue > 10,000)
SELECT 
    city,
    COUNT(order_id) AS orders_count,
    SUM(total_sales) AS city_revenue
FROM sales_orders
GROUP BY city
HAVING SUM(total_sales) > 10000
ORDER BY city_revenue DESC;

-- Q4: Top 5 Customers by Total Spending
SELECT 
    customer_id,
    customer_name,
    city,
    COUNT(order_id) AS orders_placed,
    SUM(total_sales) AS total_spent
FROM sales_orders
GROUP BY customer_id, customer_name, city
ORDER BY total_spent DESC
LIMIT 5;

-- Q5: Monthly Sales Trend
SELECT 
    MONTHNAME(order_date) AS sales_month,
    COUNT(order_id) AS total_orders,
    SUM(total_sales) AS monthly_revenue
FROM sales_orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);
