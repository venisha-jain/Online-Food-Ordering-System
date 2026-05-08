USE FoodOrderingSystem;
INSERT INTO Restaurants
(restaurant_name, location, rating)
VALUES
('Spice Hub', 'Ahmedabad', 4.5),
('Pizza Point', 'Surat', 4.2),
('Healthy Bites', 'Vadodara', 4.7),
('Food Factory', 'Rajkot', 4.1),
('Urban Tadka', 'Ahmedabad', 4.6);

INSERT INTO Customers
(customer_name,email,phone,city,signup_date)
VALUES
('Amit Shah','amit@gmail.com','9876543210','Ahmedabad','2025-01-10'),
('Riya Patel','riya@gmail.com','9876543211','Surat','2025-01-12'),
('Karan Mehta','karan@gmail.com','9876543212','Vadodara','2025-01-15'),
('Sneha Jain','sneha@gmail.com','9876543213','Rajkot','2025-01-20'),
('Rahul Verma','rahul@gmail.com','9876543214','Ahmedabad','2025-02-01'),
('Pooja Shah','pooja@gmail.com','9876543215','Surat','2025-02-05'),
('Yash Patel','yash@gmail.com','9876543216','Vadodara','2025-02-10'),
('Nidhi Mehta','nidhi@gmail.com','9876543217','Rajkot','2025-02-15'),
('Aryan Joshi','aryan@gmail.com','9876543218','Ahmedabad','2025-03-01'),
('Priya Desai','priya@gmail.com','9876543219','Surat','2025-03-05');

INSERT INTO Food_Items
(food_name,category,price,restaurant_id,is_available)
VALUES
('Paneer Pizza','Pizza',250,2,TRUE),
('Veg Burger','Fast Food',120,1,TRUE),
('Pasta','Italian',180,2,TRUE),
('Salad Bowl','Healthy',150,3,TRUE),
('Cheese Sandwich','Fast Food',100,4,TRUE),
('Masala Dosa','South Indian',140,1,TRUE),
('Veg Biryani','Indian',220,5,TRUE),
('Cold Coffee','Beverage',90,3,TRUE),
('French Fries','Fast Food',110,2,TRUE),
('Chocolate Shake','Beverage',130,4,TRUE);

INSERT INTO Payments
(payment_method,payment_status,transaction_date)
VALUES
('UPI','Success','2025-05-01'),
('Credit Card','Success','2025-05-02'),
('Cash','Pending','2025-05-03'),
('Debit Card','Success','2025-05-04'),
('UPI','Success','2025-05-05'),
('Cash','Success','2025-05-06'),
('Credit Card','Pending','2025-05-07'),
('UPI','Success','2025-05-08'),
('Debit Card','Success','2025-05-09'),
('Cash','Success','2025-05-10');

INSERT INTO Orders
(customer_id,payment_id,order_date,order_status,delivery_time,total_amount)
VALUES
(1,1,'2025-05-01','Delivered',30,370),
(2,2,'2025-05-02','Delivered',40,250),
(3,3,'2025-05-03','Preparing',20,150),
(4,4,'2025-05-04','Delivered',35,320),
(5,5,'2025-05-05','Delivered',25,450),
(6,6,'2025-05-06','Cancelled',0,0),
(7,7,'2025-05-07','Preparing',15,210),
(8,8,'2025-05-08','Delivered',28,390),
(9,9,'2025-05-09','Delivered',32,280),
(10,10,'2025-05-10','On the Way',18,170);

INSERT INTO Order_Details
(order_id,food_id,quantity,subtotal)
VALUES
(1,1,1,250),
(1,2,1,120),
(2,3,1,180),
(2,9,1,70),
(3,4,1,150),
(4,6,2,280),
(4,8,1,40),
(5,7,2,440),
(5,10,1,130),
(7,2,1,120),
(7,5,1,90),
(8,1,1,250),
(8,9,1,110),
(9,3,1,180),
(9,10,1,100),
(10,8,1,90),
(10,2,1,80);

INSERT INTO Delivery
(order_id,delivery_partner,delivery_status,delivery_time)
VALUES
(1,'Rahul','Delivered',30),
(2,'Aman','Delivered',40),
(3,'Vikas','Preparing',20),
(4,'Kunal','Delivered',35),
(5,'Ramesh','Delivered',25),
(7,'Akash','Preparing',15),
(8,'Suresh','Delivered',28),
(9,'Manoj','Delivered',32),
(10,'Deep','On the Way',18);