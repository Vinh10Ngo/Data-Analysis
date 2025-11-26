-- Khách hàng VIP: mua > 3 đơn hoặc > 5000 tiền
SELECT c.id, SUM(o.price*o.quantity) AS total_spent, COUNT(o.order_id) AS orders_count
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
HAVING SUM(o.price*o.quantity) > 5000 OR COUNT(o.order_id) > 3;