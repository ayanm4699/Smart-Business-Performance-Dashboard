CREATE TABLE orders (
    order_id VARCHAR(10),
    order_date DATE,
    customer_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT,
    sales DECIMAL(10,2),
    profit DECIMAL(10,2),
    region VARCHAR(20)
);
CREATE TABLE customers (
    customer_id VARCHAR(10),
    customer_name VARCHAR(50),
    customer_type VARCHAR(10),
    city VARCHAR(30),
    state_ VARCHAR(30)
);
CREATE TABLE products (
    product_id VARCHAR(10),
    product_name VARCHAR(50),
    category VARCHAR(20),
    cost_price DECIMAL(10,2),
    stock_qty INT      
);
CREATE TABLE inventory (
    product_id VARCHAR(10),
    last_restock_date DATE,
    warehouse VARCHAR(10),
    reorder_level INT
);

select*from orders
select*from customers
select*from products
select*from inventory

-- Total Sales & Profit (KPIs)
SELECT 
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM orders;

-- Monthly Sales Trend
SELECT 
    DATE_TRUNC('month', order_date) AS month,
    SUM(sales) AS monthly_sales
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

-- Region-wise Performance
SELECT 
    region,
    SUM(sales) AS sales,
    SUM(profit) AS profit
FROM orders
GROUP BY region;

-- Top 5 Products by Sales
SELECT 
    p.product_name,
    SUM(o.sales) AS total_sales
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 5;

-- New vs Repeat Customer Sales
SELECT 
    c.customer_type,
    SUM(o.sales) AS total_sales
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.customer_type;

-- Low Stock Alert
SELECT 
    p.product_name,
    p.stock_qty,
    i.reorder_level
FROM products p
JOIN inventory i
ON p.product_id = i.product_id
WHERE p.stock_qty < i.reorder_level;





