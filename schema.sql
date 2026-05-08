CREATE DATABASE FoodOrderingSystem;

USE FoodOrderingSystem;

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    signup_date DATE
);

-- Restaurants Table
CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    location VARCHAR(100),
    rating DECIMAL(2,1)
);

-- Food Items Table
CREATE TABLE Food_Items (
    food_id INT PRIMARY KEY AUTO_INCREMENT,
    food_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    restaurant_id INT,
    is_available BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (restaurant_id)
    REFERENCES Restaurants(restaurant_id)
);

-- Payments Table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    transaction_date DATE
);

-- Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    payment_id INT,
    order_date DATE,
    order_status VARCHAR(50),
    delivery_time INT,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY (payment_id)
    REFERENCES Payments(payment_id)
);

-- Order Details Table
CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    food_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (food_id)
    REFERENCES Food_Items(food_id)
);

-- Delivery Table
CREATE TABLE Delivery (
    delivery_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    delivery_partner VARCHAR(100),
    delivery_status VARCHAR(50),
    delivery_time INT,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);