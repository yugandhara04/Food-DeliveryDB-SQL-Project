INSERT INTO customers (customer_name, phone_no, city, signup_date) VALUES
('Aarav Sharma', '9876543210', 'Mumbai', '2024-01-10'),
('Neha Verma', '9876501234', 'Delhi', '2024-01-15'),
('Rahul Mehta', '9876598765', 'Pune', '2024-02-01'),
('Simran Kaur', '9876512345', 'Chandigarh', '2024-02-10'),
('Rohit Patel', '9876534567', 'Ahmedabad', '2024-02-20');

INSERT INTO restaurants (restaurant_name, city, rating ) VALUES
('Pizza Palace', 'Mumbai', 4.5),
('Burger Hub', 'Delhi', 4.2),
('Spice Villa', 'Pune', 4.6),
('Punjabi Tadka', 'Chandigarh', 4.4),
('Gujarati Thali', 'Ahmedabad', 4.3),
('King Momo & Chinese','Pune',4.9);

INSERT INTO menu_items ( restaurant_id,item_name, price) VALUES
(1, 'Margherita Pizza', 299),
(1, 'Farmhouse Pizza', 399),
(2, 'Cheese Burger', 199),
(2, 'Veg Burger', 149),
(4, 'Paneer Butter Masala', 249),
(4, 'Butter Naan', 49),
(4, 'Chole Bhature', 199),
(5, 'Gujarati Thali', 299),
(6 ,'Tandoori M0mo', 180),
(6,'Chinese Exotica', 550);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(19, '2024-02-01' , 698),
(20, '2024-03-02' , 348),
(21, '2024-01-03' , 498),
(22, '2024-02-04' , 199),
(23, '2024-03-05' , 299);


INSERT INTO order_items (order_id, item_id, quantity, total_amount) VALUES
(22, 1, 1, 299),
(22, 2, 1, 399),
(23, 3, 1, 199),
(23, 4, 1, 149),
(24, 5, 2, 498),
(25, 7, 1, 199),
(26, 8, 1, 299),
(24, 9, 4, 720);

INSERT INTO delivery (order_id, delivery_partner,  delivery_date, deliver_time_minutes,delivery_status) VALUES
(22, 'Ravi', '2024-03-01 11:20:00',30, 'Delivered'),
(23, 'Amit','2024-03-02 20:40:00',25, 'Delivered'), 
(24, 'Suresh','2024-03-03 13:40:00',40, 'Delivered'),
(25, 'Vikas','2024-03-04 21:35:00',35, 'Delivered'),
(26, 'Manoj','2024-01-27 23:35:00', 20,'Pending');