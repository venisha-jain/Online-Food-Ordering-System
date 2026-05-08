USE FoodOrderingSystem;
-- Show all customers
SELECT * FROM Customers;

-- Show all food items
SELECT * FROM Food_Items;

-- Total orders by customer
SELECT customer_id,
COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id;

-- Delivered orders
SELECT *
FROM Orders
WHERE order_status = 'Delivered';

-- Highest order amount
SELECT MAX(total_amount)
FROM Orders;