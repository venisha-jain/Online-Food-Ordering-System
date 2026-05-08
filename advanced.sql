USE FoodOrderingSystem;

-- Rank customers by spending
SELECT c.customer_name,
SUM(o.total_amount) AS total_spent,
RANK() OVER(ORDER BY SUM(o.total_amount) DESC) AS ranking
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- Running revenue total
SELECT order_date,
total_amount,
SUM(total_amount)
OVER(ORDER BY order_date) AS running_total
FROM Orders;

-- Monthly revenue
SELECT MONTH(order_date) AS month,
SUM(total_amount) AS revenue
FROM Orders
GROUP BY MONTH(order_date);

-- Average delivery time
SELECT AVG(delivery_time)
AS avg_delivery_time
FROM Delivery;