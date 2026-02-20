-- Create table
CREATE TABLE online_sales (
    order_id INTEGER PRIMARY KEY,
    order_date TEXT,
    product_id INTEGER,
    amount REAL
);

-- Insert data
INSERT INTO online_sales (order_id, order_date, product_id, amount) VALUES
(1, '2024-01-05', 101, 250.00),
(2, '2024-01-15', 102, 300.00),
(3, '2024-02-10', 103, 150.00),
(4, '2024-02-18', 101, 400.00),
(5, '2024-03-02', 104, 500.00),
(6, '2024-03-20', 105, 350.00),
(7, '2024-03-25', 101, 200.00);

-- Monthly analysis
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS monthly_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY year, month
ORDER BY year, month;