-- Doanh thu theo tháng
SELECT 
    DATE_TRUNC('month', order_date) AS month,
    SUM(price*quantity) AS total_revenue
FROM orders
GROUP BY month
ORDER BY month;
