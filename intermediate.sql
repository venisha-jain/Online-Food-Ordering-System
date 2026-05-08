USE FoodOrderingSystem;

-- Customer order details
SELECT c.customer_name,
o.order_id,
o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

-- Food items in each order
SELECT o.order_id,
f.food_name,
od.quantity
FROM Orders o
JOIN Order_Details od
ON o.order_id = od.order_id
JOIN Food_Items f
ON od.food_id = f.food_id;

-- Most ordered food item
SELECT f.food_name,
SUM(od.quantity) AS total_quantity
FROM Food_Items f
JOIN Order_Details od
ON f.food_id = od.food_id
GROUP BY f.food_name
ORDER BY total_quantity DESC;

