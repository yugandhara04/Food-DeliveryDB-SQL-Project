

CREATE database food_delivery_db;
use food_delivery_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    phone_no VARCHAR(20),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    city VARCHAR(50),
    rating DECIMAL(10 , 2 )
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT,
    item_name VARCHAR(100),
    price DECIMAL(10 , 2 ),
    FOREIGN KEY (restaurant_id)
        REFERENCES restaurants (restaurant_id)
);


CREATE TABLE orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT,
     customer_id INT,
     order_date DATE,
     total_amount DECIMAL(10,2),
     FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    total_amount DECIMAL(10 , 2 ),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    FOREIGN KEY (item_id)
        REFERENCES menu_items(item_id)
);

CREATE TABLE delivery (
    delivery_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    delivery_partner VARCHAR(100),
    delivery_date DATETIME,
    deliver_time_minutes INT,
    delivery_status VARCHAR(20),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
);
