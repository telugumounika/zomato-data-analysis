# Zomato-Style MySQL Database for Data Analysis Practice

CREATE DATABASE zomato_analytics;
USE zomato_analytics;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    gender ENUM('Male','Female','Other'),
    city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL,
    loyalty_points INT DEFAULT 0,
    status ENUM('Active','Inactive') DEFAULT 'Active'
);


CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(120) NOT NULL,
    city VARCHAR(50) NOT NULL,
    cuisine VARCHAR(80) NOT NULL,
    average_rating DECIMAL(2,1) DEFAULT 0.0,
    delivery_time INT,
    opening_time TIME,
    closing_time TIME,
    cost_for_two DECIMAL(10,2),
    is_active BOOLEAN DEFAULT TRUE
);


CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY AUTO_INCREMENT,
    partner_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50),
    vehicle_type ENUM('Bike','Scooter','Cycle'),
    joining_date DATE,
    rating DECIMAL(2,1),
    total_deliveries INT DEFAULT 0,
    status ENUM('Available','Busy','Offline') DEFAULT 'Available'
);


CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(120) NOT NULL,
    category ENUM('Veg','Non-Veg','Beverage','Dessert') NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    calories INT,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    partner_id INT,
    order_date DATETIME NOT NULL,
    delivery_time INT,
    order_status ENUM('Placed','Preparing','Out for Delivery','Delivered','Cancelled') DEFAULT 'Placed',
    total_amount DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) DEFAULT 0,
    final_amount DECIMAL(10,2) NOT NULL,
    delivery_address VARCHAR(255),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id)
);


CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_mode ENUM('UPI','Credit Card','Debit Card','Cash','Net Banking','Wallet'),
    payment_status ENUM('Success','Pending','Failed') DEFAULT 'Success',
    payment_date DATETIME,
    amount_paid DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    review_text VARCHAR(255),
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers (full_name, email, phone, gender, city, signup_date, loyalty_points, status) VALUES
('Aarav Sharma','aarav.sharma@gmail.com','9876500001','Male','Hyderabad','2024-01-10',120,'Active'),
('Priya Reddy','priya.reddy@gmail.com','9876500002','Female','Bengaluru','2024-01-12',300,'Active'),
('Rohan Verma','rohan.verma@gmail.com','9876500003','Male','Chennai','2024-01-14',150,'Active'),
('Sneha Iyer','sneha.iyer@gmail.com','9876500004','Female','Mumbai','2024-01-16',500,'Active'),
('Vikram Singh','vikram.singh@gmail.com','9876500005','Male','Delhi','2024-01-18',80,'Active'),
('Neha Kapoor','neha.kapoor@gmail.com','9876500006','Female','Pune','2024-01-20',250,'Active'),
('Rahul Nair','rahul.nair@gmail.com','9876500007','Male','Kochi','2024-01-22',90,'Active'),
('Ananya Das','ananya.das@gmail.com','9876500008','Female','Kolkata','2024-01-25',430,'Active'),
('Karthik Rao','karthik.rao@gmail.com','9876500009','Male','Hyderabad','2024-01-28',210,'Active'),
('Meera Joshi','meera.joshi@gmail.com','9876500010','Female','Ahmedabad','2024-02-01',350,'Active'),
('Aditya Kulkarni','aditya.k@gmail.com','9876500011','Male','Pune','2024-02-03',175,'Active'),
('Pooja Menon','pooja.m@gmail.com','9876500012','Female','Kochi','2024-02-04',90,'Active'),
('Siddharth Jain','sid.jain@gmail.com','9876500013','Male','Jaipur','2024-02-05',220,'Active'),
('Divya Patel','divya.p@gmail.com','9876500014','Female','Surat','2024-02-06',140,'Active'),
('Nikhil Gupta','nikhil.g@gmail.com','9876500015','Male','Delhi','2024-02-07',450,'Active'),
('Lavanya Krishnan','lavanya.k@gmail.com','9876500016','Female','Chennai','2024-02-08',330,'Active'),
('Arjun Bhat','arjun.b@gmail.com','9876500017','Male','Mysuru','2024-02-09',100,'Active'),
('Ishita Roy','ishita.r@gmail.com','9876500018','Female','Kolkata','2024-02-10',200,'Active'),
('Manoj Yadav','manoj.y@gmail.com','9876500019','Male','Lucknow','2024-02-11',170,'Active'),
('Kavya Shetty','kavya.s@gmail.com','9876500020','Female','Mangaluru','2024-02-12',410,'Active'),
('Harsh Agarwal','harsh.a@gmail.com','9876500021','Male','Indore','2024-02-13',180,'Active'),
('Ritika Malhotra','ritika.m@gmail.com','9876500022','Female','Chandigarh','2024-02-14',390,'Active'),
('Amit Tiwari','amit.t@gmail.com','9876500023','Male','Bhopal','2024-02-15',130,'Active'),
('Shreya Banerjee','shreya.b@gmail.com','9876500024','Female','Kolkata','2024-02-16',275,'Active'),
('Deepak Choudhary','deepak.c@gmail.com','9876500025','Male','Nagpur','2024-02-17',95,'Active'),
('Nandini Rao','nandini.r@gmail.com','9876500026','Female','Hyderabad','2024-02-18',500,'Active'),
('Yash Mehta','yash.m@gmail.com','9876500027','Male','Mumbai','2024-02-19',145,'Active'),
('Sonal Arora','sonal.a@gmail.com','9876500028','Female','Delhi','2024-02-20',215,'Active'),
('Pranav Desai','pranav.d@gmail.com','9876500029','Male','Ahmedabad','2024-02-21',165,'Active'),
('Tanya Pillai','tanya.p@gmail.com','9876500030','Female','Kochi','2024-02-22',370,'Active'),
('Rakesh Kumar','rakesh.k@gmail.com','9876500031','Male','Patna','2024-02-23',110,'Active'),
('Bhavna Shah','bhavna.s@gmail.com','9876500032','Female','Surat','2024-02-24',285,'Active'),
('Omkar Patil','omkar.p@gmail.com','9876500033','Male','Pune','2024-02-25',195,'Active'),
('Simran Kaur','simran.k@gmail.com','9876500034','Female','Amritsar','2024-02-26',205,'Active'),
('Varun Saxena','varun.s@gmail.com','9876500035','Male','Noida','2024-02-27',320,'Active'),
('Aishwarya Nair','aish.n@gmail.com','9876500036','Female','Thiruvananthapuram','2024-02-28',150,'Active'),
('Kunal Sinha','kunal.s@gmail.com','9876500037','Male','Ranchi','2024-03-01',260,'Active'),
('Payal Ghosh','payal.g@gmail.com','9876500038','Female','Kolkata','2024-03-02',110,'Active'),
('Mohit Arora','mohit.a@gmail.com','9876500039','Male','Delhi','2024-03-03',490,'Active'),
('Rekha Iyer','rekha.i@gmail.com','9876500040','Female','Chennai','2024-03-04',180,'Active'),
('Tarun Malviya','tarun.m@gmail.com','9876500041','Male','Udaipur','2024-03-05',275,'Active'),
('Geeta Sharma','geeta.s@gmail.com','9876500042','Female','Jaipur','2024-03-06',210,'Active'),
('Naveen Reddy','naveen.r@gmail.com','9876500043','Male','Hyderabad','2024-03-07',350,'Active'),
('Pallavi Jain','pallavi.j@gmail.com','9876500044','Female','Indore','2024-03-08',130,'Active'),
('Suresh Babu','suresh.b@gmail.com','9876500045','Male','Vijayawada','2024-03-09',240,'Active'),
('Komal Verma','komal.v@gmail.com','9876500046','Female','Kanpur','2024-03-10',300,'Active'),
('Ajay Mishra','ajay.m@gmail.com','9876500047','Male','Varanasi','2024-03-11',120,'Active'),
('Madhuri Rao','madhuri.r@gmail.com','9876500048','Female','Bengaluru','2024-03-12',420,'Active'),
('Dev Khanna','dev.k@gmail.com','9876500049','Male','Mumbai','2024-03-13',230,'Active'),
('Riya Sen','riya.s@gmail.com','9876500050','Female','Kolkata','2024-03-14',310,'Active');




INSERT INTO restaurants (restaurant_name, city, cuisine, average_rating, delivery_time, opening_time, closing_time, cost_for_two, is_active) VALUES
('Paradise Biryani','Hyderabad','Biryani',4.5,35,'10:00:00','23:00:00',700,TRUE),
('Meghana Foods','Bengaluru','South Indian',4.4,30,'09:00:00','23:30:00',600,TRUE),
('A2B Restaurant','Chennai','South Indian',4.2,25,'08:00:00','22:30:00',500,TRUE),
('Burger Hub','Mumbai','Fast Food',4.1,28,'11:00:00','23:59:00',450,TRUE),
('Delhi Spice','Delhi','North Indian',4.3,40,'10:00:00','23:00:00',800,TRUE),
('Punjabi Tadka','Pune','Punjabi',4.0,32,'10:30:00','22:45:00',650,TRUE),
('Malabar Kitchen','Kochi','Kerala',4.6,29,'09:30:00','22:00:00',550,TRUE),
('Kolkata Rolls','Kolkata','Street Food',4.2,20,'11:00:00','23:00:00',350,TRUE),
('Bawarchi','Hyderabad','Biryani',4.5,33,'10:00:00','23:00:00',750,TRUE),
('Gujju Delight','Ahmedabad','Gujarati',4.1,26,'09:00:00','22:00:00',450,TRUE),
('Pizza Planet','Pune','Italian',4.0,30,'11:00:00','23:59:00',700,TRUE),
('Dosa Corner','Kochi','South Indian',4.4,18,'07:00:00','21:30:00',300,TRUE),
('Royal Treat','Jaipur','Rajasthani',4.3,38,'10:00:00','22:30:00',900,TRUE),
('Surati Snacks','Surat','Snacks',4.0,15,'08:00:00','21:00:00',250,TRUE),
('Mughlai House','Delhi','Mughlai',4.6,42,'11:00:00','23:59:00',1200,TRUE),
('Chettinad Express','Chennai','Chettinad',4.5,35,'10:00:00','22:30:00',850,TRUE),
('Cafe Mysore','Mysuru','Cafe',4.1,22,'08:00:00','22:00:00',400,TRUE),
('Bengal Bistro','Kolkata','Bengali',4.3,28,'09:00:00','22:30:00',650,TRUE),
('Awadhi Zaika','Lucknow','Awadhi',4.4,36,'10:30:00','23:00:00',900,TRUE),
('Coastal Curry','Mangaluru','Seafood',4.5,31,'10:00:00','22:00:00',1000,TRUE),
('Indori Junction','Indore','Street Food',4.1,19,'08:00:00','22:00:00',300,TRUE),
('Amritsari Kulcha','Chandigarh','Punjabi',4.4,27,'09:00:00','22:00:00',500,TRUE),
('Bhopal Bites','Bhopal','North Indian',4.0,25,'10:00:00','22:00:00',550,TRUE),
('Sweet Bengal','Kolkata','Desserts',4.5,20,'09:00:00','21:00:00',400,TRUE),
('Nagpur Grill','Nagpur','BBQ',4.2,34,'11:00:00','23:00:00',950,TRUE),
('Spicy Andhra','Hyderabad','Andhra',4.6,30,'10:00:00','23:00:00',800,TRUE),
('Bombay Sandwich','Mumbai','Fast Food',4.0,17,'08:00:00','22:00:00',250,TRUE),
('Capital Kitchen','Delhi','Chinese',4.1,24,'11:00:00','23:00:00',650,TRUE),
('Gujarati Rasoi','Ahmedabad','Gujarati',4.3,26,'09:00:00','22:00:00',550,TRUE),
('Kerala Meals','Kochi','Kerala',4.5,21,'08:00:00','21:30:00',450,TRUE),
('Patna Flavours','Patna','North Indian',4.0,32,'10:00:00','22:00:00',500,TRUE),
('Surat Sweets','Surat','Desserts',4.2,16,'08:00:00','21:00:00',300,TRUE),
('Pune Cafe','Pune','Cafe',4.1,20,'09:00:00','22:00:00',400,TRUE),
('Punjab Grill','Amritsar','Punjabi',4.6,33,'10:00:00','23:00:00',950,TRUE),
('Noida Biryani','Noida','Biryani',4.2,35,'10:00:00','23:00:00',700,TRUE),
('Trivandrum Taste','Thiruvananthapuram','Kerala',4.3,24,'09:00:00','22:00:00',500,TRUE),
('Ranchi Rasoi','Ranchi','Jharkhand',4.0,28,'10:00:00','22:00:00',450,TRUE),
('Bengal Cafe','Kolkata','Cafe',4.1,19,'08:00:00','22:00:00',350,TRUE),
('Old Delhi Eats','Delhi','Street Food',4.5,18,'10:00:00','23:30:00',300,TRUE),
('Chennai Curry','Chennai','South Indian',4.4,27,'09:00:00','22:00:00',600,TRUE),
('Udaipur Palace','Udaipur','Rajasthani',4.5,40,'11:00:00','23:00:00',1100,TRUE),
('Pink City Foods','Jaipur','North Indian',4.2,29,'10:00:00','22:30:00',650,TRUE),
('Hyderabadi House','Hyderabad','Biryani',4.6,34,'10:00:00','23:59:00',900,TRUE),
('Indore Chaat','Indore','Street Food',4.3,15,'08:00:00','21:00:00',250,TRUE),
('Vijayawada Spice','Vijayawada','Andhra',4.5,31,'10:00:00','22:30:00',700,TRUE),
('Kanpur Kitchen','Kanpur','North Indian',4.0,30,'10:00:00','22:00:00',500,TRUE),
('Banaras Bhojan','Varanasi','North Indian',4.3,33,'10:00:00','22:00:00',600,TRUE),
('Silicon Bites','Bengaluru','Fast Food',4.1,22,'10:00:00','23:00:00',450,TRUE),
('Marine Drive Cafe','Mumbai','Cafe',4.4,25,'09:00:00','23:00:00',750,TRUE),
('Howrah Kitchen','Kolkata','Bengali',4.5,27,'10:00:00','22:00:00',650,TRUE);




INSERT INTO delivery_partners (partner_name, phone, city, vehicle_type, joining_date, rating, total_deliveries, status) VALUES
('Ravi Kumar','9000000101','Hyderabad','Bike','2023-01-01',4.5,1250,'Available'),
('Sanjay Rao','9000400002','Bengaluru','Scooter','2023-01-10',4.2,980,'Busy'),
('Kiran Patel','9009000003','Chennai','Bike','2023-01-12',4.7,1430,'Available'),
('Mahesh Yadav','9000700004','Mumbai','Cycle','2023-01-15',4.0,750,'Offline'),
('Arif Khan','9086000005','Delhi','Bike','2023-01-20',4.6,1600,'Available'),
('Venu Gopal','9004000006','Pune','Scooter','2023-01-25',4.1,870,'Busy'),
('Joseph Mathew','9060000007','Kochi','Bike','2023-02-01',4.8,1700,'Available'),
('Rakesh Das','9000004008','Kolkata','Cycle','2023-02-05',4.0,680,'Available'),
('Shiva Teja','9000660009','Hyderabad','Bike','2023-02-10',4.5,1220,'Busy'),
('Dhruv Shah','9078000010','Ahmedabad','Scooter','2023-02-12',4.3,910,'Available'),
('Ganesh Patil','9000200011','Pune','Bike','2023-02-15',4.4,1010,'Available'),
('Alan Thomas','9030000012','Kochi','Bike','2023-02-18',4.7,1450,'Busy'),
('Rohit Jain','9000060013','Jaipur','Scooter','2023-02-20',4.2,890,'Available'),
('Suresh Solanki','9100000014','Surat','Cycle','2023-02-25',4.1,720,'Offline'),
('Imran Ali','9000300015','Delhi','Bike','2023-03-01',4.6,1550,'Available'),
('Balaji Kumar','90001000016','Chennai','Scooter','2023-03-04',4.5,1120,'Busy'),
('Ramesh Gowda','9040000017','Mysuru','Bike','2023-03-06',4.2,860,'Available'),
('Subho Roy','9006000018','Kolkata','Cycle','2023-03-10',4.0,640,'Available'),
('Faizan Ahmed','9007000019','Lucknow','Bike','2023-03-12',4.3,920,'Busy'),
('Nithin Shetty','9009000020','Mangaluru','Scooter','2023-03-15',4.5,1200,'Available'),
('Lokesh Sharma','9000080021','Indore','Bike','2023-03-18',4.1,830,'Offline'),
('Amardeep Singh','9000002022','Chandigarh','Bike','2023-03-20',4.7,1500,'Available'),
('Prakash Verma','9000030023','Bhopal','Scooter','2023-03-25',4.0,710,'Busy'),
('Suman Ghosh','9000600024','Kolkata','Cycle','2023-03-28',4.2,780,'Available'),
('Anil Chouhan','9080000025','Nagpur','Bike','2023-04-01',4.3,960,'Available'),
('Sai Krishna','9001200026','Hyderabad','Bike','2023-04-04',4.8,1750,'Busy'),
('Raj Malhotra','9063000027','Mumbai','Scooter','2023-04-08',4.1,850,'Available'),
('Puneet Arora','9004100028','Delhi','Bike','2023-04-10',4.5,1320,'Available'),
('Jignesh Patel','9000029029','Ahmedabad','Cycle','2023-04-14',4.0,650,'Offline'),
('Ashwin Nair','9000003130','Kochi','Bike','2023-04-18',4.6,1480,'Available'),
('Mukesh Kumar','9000560031','Patna','Scooter','2023-04-20',4.2,820,'Busy'),
('Harish Mehta','9008400032','Surat','Bike','2023-04-22',4.3,930,'Available'),
('Vishal Patil','9016000033','Pune','Bike','2023-04-24',4.4,1100,'Available'),
('Gurpreet Singh','9130000034','Amritsar','Scooter','2023-04-28',4.7,1520,'Busy'),
('Ankit Saxena','9025000035','Noida','Bike','2023-05-01',4.2,880,'Available'),
('Anoop Pillai','9000550036','Thiruvananthapuram','Cycle','2023-05-04',4.0,690,'Offline'),
('Raju Sinha','9002500037','Ranchi','Bike','2023-05-06',4.1,760,'Available'),
('Bikash Ghosh','9090000038','Kolkata','Bike','2023-05-08',4.5,1280,'Busy'),
('Akash Arora','90000260039','Delhi','Scooter','2023-05-12',4.4,1080,'Available'),
('Keshav Iyer','9001800040','Chennai','Bike','2023-05-15',4.3,970,'Available'),
('Deepak Rawat','9095000041','Udaipur','Cycle','2023-05-18',4.0,620,'Offline'),
('Manish Joshi','9000420042','Jaipur','Bike','2023-05-20',4.5,1190,'Available'),
('Charan Reddy','9000760043','Hyderabad','Scooter','2023-05-25',4.6,1400,'Busy'),
('Nilesh Patidar','9067000044','Indore','Bike','2023-05-28',4.2,840,'Available'),
('Raghu Babu','9004400045','Vijayawada','Bike','2023-06-01',4.7,1510,'Available'),
('Saket Verma','9033300046','Kanpur','Cycle','2023-06-05',4.0,680,'Offline'),
('Ajit Mishra','9760000047','Varanasi','Bike','2023-06-08',4.3,940,'Available'),
('Harsha Rao','9094000048','Bengaluru','Scooter','2023-06-10',4.5,1260,'Busy'),
('Rohit Khanna','9944000049','Mumbai','Bike','2023-06-15',4.4,1130,'Available'),
('Anup Sen','9006850050','Kolkata','Cycle','2023-06-18',4.1,730,'Available');




INSERT INTO menu_items (restaurant_id, item_name, category, price, is_available, calories) VALUES
(1,'Chicken Biryani','Non-Veg',320,TRUE,850),
(1,'Mutton Biryani','Non-Veg',420,TRUE,980),
(2,'Butter Masala Dosa','Veg',180,TRUE,450),
(2,'Chicken Fried Rice','Non-Veg',240,TRUE,620),
(3,'Mini Tiffin','Veg',150,TRUE,380),
(3,'Filter Coffee','Beverage',60,TRUE,120),
(4,'Veg Burger','Veg',140,TRUE,420),
(4,'Chicken Burger','Non-Veg',190,TRUE,550),
(5,'Butter Chicken','Non-Veg',340,TRUE,710),
(5,'Paneer Naan Combo','Veg',260,TRUE,600),
(6,'Paneer Tikka','Veg',280,TRUE,500),
(6,'Lassi','Beverage',90,TRUE,180),
(7,'Kerala Fish Curry','Non-Veg',350,TRUE,690),
(7,'Appam','Veg',120,TRUE,260),
(8,'Chicken Roll','Non-Veg',160,TRUE,450),
(8,'Egg Roll','Non-Veg',120,TRUE,380),
(9,'Special Biryani','Non-Veg',390,TRUE,920),
(9,'Double Ka Meetha','Dessert',110,TRUE,290),
(10,'Gujarati Thali','Veg',250,TRUE,650),
(10,'Khaman Dhokla','Veg',90,TRUE,210),
(11,'Farmhouse Pizza','Veg',420,TRUE,860),
(11,'Garlic Bread','Veg',160,TRUE,340),
(12,'Masala Dosa','Veg',130,TRUE,420),
(12,'Cold Coffee','Beverage',110,TRUE,240),
(13,'Dal Baati Churma','Veg',320,TRUE,710),
(13,'Gatte Ki Sabzi','Veg',240,TRUE,510),
(14,'Sev Puri','Veg',90,TRUE,220),
(14,'Pav Bhaji','Veg',150,TRUE,430),
(15,'Mutton Korma','Non-Veg',420,TRUE,870),
(15,'Rumali Roti','Veg',40,TRUE,130),
(16,'Chettinad Chicken','Non-Veg',360,TRUE,760),
(16,'Lemon Rice','Veg',180,TRUE,410),
(17,'Cappuccino','Beverage',140,TRUE,180),
(17,'Veg Sandwich','Veg',160,TRUE,350),
(18,'Fish Fry','Non-Veg',310,TRUE,620),
(18,'Rasgulla','Dessert',80,TRUE,190),
(19,'Galouti Kebab','Non-Veg',390,TRUE,780),
(19,'Sheermal','Veg',70,TRUE,200),
(20,'Prawn Curry','Non-Veg',450,TRUE,810),
(20,'Neer Dosa','Veg',130,TRUE,310),
(21,'Poha','Veg',90,TRUE,240),
(21,'Jalebi','Dessert',100,TRUE,320),
(22,'Amritsari Kulcha','Veg',180,TRUE,470),
(22,'Chole','Veg',140,TRUE,360),
(23,'Chicken Curry','Non-Veg',280,TRUE,650),
(23,'Jeera Rice','Veg',160,TRUE,330),
(24,'Rosogolla','Dessert',90,TRUE,200),
(24,'Mishti Doi','Dessert',110,TRUE,240),
(25,'Tandoori Chicken','Non-Veg',390,TRUE,770),
(25,'Paneer Tikka','Veg',260,TRUE,510);


INSERT INTO orders (customer_id, restaurant_id, partner_id, order_date, delivery_time, order_status, total_amount, discount, final_amount, delivery_address) VALUES
(1,1,1,'2025-01-01 13:20:00',34,'Delivered',650,50,600,'Madhapur, Hyderabad'),
(2,2,2,'2025-01-02 19:10:00',28,'Delivered',420,20,400,'HSR Layout, Bengaluru'),
(3,3,3,'2025-01-03 08:30:00',22,'Delivered',210,0,210,'T Nagar, Chennai'),
(4,4,4,'2025-01-04 20:15:00',30,'Delivered',340,40,300,'Andheri West, Mumbai'),
(5,5,5,'2025-01-05 21:00:00',41,'Delivered',720,70,650,'Karol Bagh, Delhi'),
(6,6,6,'2025-01-06 13:40:00',29,'Delivered',480,30,450,'Kothrud, Pune'),
(7,7,7,'2025-01-07 14:10:00',26,'Delivered',520,20,500,'MG Road, Kochi'),
(8,8,8,'2025-01-08 18:20:00',19,'Delivered',250,0,250,'Salt Lake, Kolkata'),
(9,9,9,'2025-01-09 20:40:00',33,'Delivered',780,80,700,'Gachibowli, Hyderabad'),
(10,10,10,'2025-01-10 12:50:00',24,'Delivered',390,40,350,'Navrangpura, Ahmedabad'),
(11,11,11,'2025-01-11 19:00:00',31,'Delivered',620,70,550,'Baner, Pune'),
(12,12,12,'2025-01-12 08:20:00',18,'Delivered',210,10,200,'Fort Kochi, Kochi'),
(13,13,13,'2025-01-13 21:10:00',37,'Delivered',840,90,750,'Malviya Nagar, Jaipur'),
(14,14,14,'2025-01-14 17:30:00',15,'Delivered',180,0,180,'Adajan, Surat'),
(15,15,15,'2025-01-15 22:00:00',42,'Delivered',1120,120,1000,'Connaught Place, Delhi'),
(16,16,16,'2025-01-16 20:20:00',34,'Delivered',760,60,700,'Velachery, Chennai'),
(17,17,17,'2025-01-17 16:00:00',20,'Delivered',320,20,300,'VV Mohalla, Mysuru'),
(18,18,18,'2025-01-18 19:50:00',27,'Delivered',530,30,500,'Howrah, Kolkata'),
(19,19,19,'2025-01-19 21:15:00',35,'Delivered',980,80,900,'Hazratganj, Lucknow'),
(20,20,20,'2025-01-20 13:10:00',30,'Delivered',850,50,800,'Bejai, Mangaluru'),
(21,21,21,'2025-01-21 09:00:00',17,'Delivered',190,10,180,'Vijay Nagar, Indore'),
(22,22,22,'2025-01-22 20:10:00',26,'Delivered',460,10,450,'Sector 17, Chandigarh'),
(23,23,23,'2025-01-23 14:50:00',23,'Delivered',340,40,300,'MP Nagar, Bhopal'),
(24,24,24,'2025-01-24 18:40:00',18,'Delivered',220,20,200,'Park Street, Kolkata'),
(25,25,25,'2025-01-25 21:40:00',33,'Delivered',870,70,800,'Dharampeth, Nagpur'),
(26,26,26,'2025-01-26 13:30:00',29,'Delivered',760,60,700,'Kukatpally, Hyderabad'),
(27,27,27,'2025-01-27 17:10:00',16,'Delivered',260,10,250,'Bandra, Mumbai'),
(28,28,28,'2025-01-28 20:30:00',22,'Delivered',540,40,500,'Saket, Delhi'),
(29,29,29,'2025-01-29 12:20:00',24,'Delivered',420,20,400,'Satellite, Ahmedabad'),
(30,30,30,'2025-01-30 13:40:00',19,'Delivered',310,10,300,'Edappally, Kochi'),
(31,31,31,'2025-02-01 19:20:00',31,'Delivered',530,30,500,'Kankarbagh, Patna'),
(32,32,32,'2025-02-02 17:40:00',15,'Delivered',220,20,200,'Vesu, Surat'),
(33,33,33,'2025-02-03 10:30:00',18,'Delivered',320,20,300,'Shivaji Nagar, Pune'),
(34,34,34,'2025-02-04 20:40:00',32,'Delivered',980,80,900,'Hall Bazaar, Amritsar'),
(35,35,35,'2025-02-05 21:00:00',34,'Delivered',740,40,700,'Sector 62, Noida'),
(36,36,36,'2025-02-06 13:15:00',21,'Delivered',360,10,350,'Kowdiar, Trivandrum'),
(37,37,37,'2025-02-07 14:30:00',26,'Delivered',420,20,400,'Main Road, Ranchi'),
(38,38,38,'2025-02-08 18:00:00',17,'Delivered',260,10,250,'Dum Dum, Kolkata'),
(39,39,39,'2025-02-09 20:10:00',18,'Delivered',320,20,300,'Chandni Chowk, Delhi'),
(40,40,40,'2025-02-10 19:40:00',25,'Delivered',520,20,500,'Anna Nagar, Chennai'),
(41,41,41,'2025-02-11 21:10:00',38,'Delivered',1180,80,1100,'Lake Palace Road, Udaipur'),
(42,42,42,'2025-02-12 20:20:00',27,'Delivered',680,30,650,'C Scheme, Jaipur'),
(43,43,43,'2025-02-13 22:00:00',33,'Delivered',920,70,850,'Begumpet, Hyderabad'),
(44,44,44,'2025-02-14 16:10:00',15,'Delivered',280,30,250,'Palasia, Indore'),
(45,45,45,'2025-02-15 13:20:00',29,'Delivered',760,60,700,'Benz Circle, Vijayawada'),
(46,46,46,'2025-02-16 20:50:00',28,'Delivered',420,20,400,'Civil Lines, Kanpur'),
(47,47,47,'2025-02-17 19:00:00',31,'Delivered',640,40,600,'Dashashwamedh, Varanasi'),
(48,48,48,'2025-02-18 18:40:00',20,'Delivered',360,10,350,'Whitefield, Bengaluru'),
(49,49,49,'2025-02-19 17:50:00',24,'Delivered',780,30,750,'Marine Lines, Mumbai'),
(50,50,50,'2025-02-20 20:30:00',25,'Delivered',680,30,650,'New Town, Kolkata');



INSERT INTO payments (order_id, payment_mode, payment_status, payment_date, amount_paid) VALUES
(1,'UPI','Success','2025-01-01 13:25:00',600),
(2,'Credit Card','Success','2025-01-02 19:12:00',400),
(3,'Cash','Success','2025-01-03 08:35:00',210),
(4,'Wallet','Success','2025-01-04 20:17:00',300),
(5,'Debit Card','Success','2025-01-05 21:03:00',650),
(6,'UPI','Success','2025-01-06 13:42:00',450),
(7,'Net Banking','Success','2025-01-07 14:15:00',500),
(8,'Cash','Success','2025-01-08 18:25:00',250),
(9,'UPI','Success','2025-01-09 20:42:00',700),
(10,'Credit Card','Success','2025-01-10 12:55:00',350),
(11,'Wallet','Success','2025-01-11 19:05:00',550),
(12,'UPI','Success','2025-01-12 08:22:00',200),
(13,'Debit Card','Success','2025-01-13 21:15:00',750),
(14,'Cash','Success','2025-01-14 17:35:00',180),
(15,'Credit Card','Success','2025-01-15 22:05:00',1000),
(16,'UPI','Success','2025-01-16 20:25:00',700),
(17,'Wallet','Success','2025-01-17 16:05:00',300),
(18,'Net Banking','Success','2025-01-18 19:55:00',500),
(19,'Debit Card','Success','2025-01-19 21:20:00',900),
(20,'UPI','Success','2025-01-20 13:12:00',800),
(21,'Cash','Success','2025-01-21 09:05:00',180),
(22,'Credit Card','Success','2025-01-22 20:15:00',450),
(23,'UPI','Success','2025-01-23 14:55:00',300),
(24,'Wallet','Success','2025-01-24 18:42:00',200),
(25,'Debit Card','Success','2025-01-25 21:45:00',800),
(26,'UPI','Success','2025-01-26 13:35:00',700),
(27,'Cash','Success','2025-01-27 17:15:00',250),
(28,'Credit Card','Success','2025-01-28 20:35:00',500),
(29,'Net Banking','Success','2025-01-29 12:25:00',400),
(30,'UPI','Success','2025-01-30 13:45:00',300),
(31,'Wallet','Success','2025-02-01 19:25:00',500),
(32,'Cash','Success','2025-02-02 17:45:00',200),
(33,'UPI','Success','2025-02-03 10:35:00',300),
(34,'Debit Card','Success','2025-02-04 20:45:00',900),
(35,'Credit Card','Success','2025-02-05 21:05:00',700),
(36,'UPI','Success','2025-02-06 13:20:00',350),
(37,'Wallet','Success','2025-02-07 14:35:00',400),
(38,'Cash','Success','2025-02-08 18:05:00',250),
(39,'UPI','Success','2025-02-09 20:15:00',300),
(40,'Credit Card','Success','2025-02-10 19:45:00',500),
(41,'Debit Card','Success','2025-02-11 21:15:00',1100),
(42,'UPI','Success','2025-02-12 20:25:00',650),
(43,'Wallet','Success','2025-02-13 22:05:00',850),
(44,'Cash','Success','2025-02-14 16:15:00',250),
(45,'UPI','Success','2025-02-15 13:25:00',700),
(46,'Credit Card','Success','2025-02-16 20:55:00',400),
(47,'Debit Card','Success','2025-02-17 19:05:00',600),
(48,'UPI','Success','2025-02-18 18:45:00',350),
(49,'Wallet','Success','2025-02-19 17:55:00',750),
(50,'Net Banking','Success','2025-02-20 20:35:00',650);


INSERT INTO reviews (customer_id, restaurant_id, order_id, rating, review_text, review_date) VALUES
(1,1,1,5,'Amazing biryani and quick delivery','2025-01-01'),
(2,2,2,4,'Good dosa and packaging','2025-01-02'),
(3,3,3,4,'Affordable breakfast combo','2025-01-03'),
(4,4,4,3,'Burger was decent','2025-01-04'),
(5,5,5,5,'Excellent butter chicken','2025-01-05'),
(6,6,6,4,'Paneer tikka tasted fresh','2025-01-06'),
(7,7,7,5,'Loved the Kerala fish curry','2025-01-07'),
(8,8,8,4,'Rolls were tasty','2025-01-08'),
(9,9,9,5,'Authentic Hyderabadi biryani','2025-01-09'),
(10,10,10,4,'Gujarati thali was filling','2025-01-10'),
(11,11,11,4,'Pizza was hot and cheesy','2025-01-11'),
(12,12,12,5,'Best masala dosa','2025-01-12'),
(13,13,13,5,'Traditional Rajasthani food','2025-01-13'),
(14,14,14,3,'Snacks were average','2025-01-14'),
(15,15,15,5,'Fantastic Mughlai dishes','2025-01-15'),
(16,16,16,4,'Spicy and flavorful chicken','2025-01-16'),
(17,17,17,4,'Nice cafe atmosphere','2025-01-17'),
(18,18,18,5,'Fresh Bengali sweets','2025-01-18'),
(19,19,19,5,'Kebabs were delicious','2025-01-19'),
(20,20,20,4,'Seafood tasted fresh','2025-01-20'),
(21,21,21,4,'Poha was good','2025-01-21'),
(22,22,22,5,'Kulcha was amazing','2025-01-22'),
(23,23,23,3,'Food was okay','2025-01-23'),
(24,24,24,5,'Desserts were excellent','2025-01-24'),
(25,25,25,4,'BBQ chicken was juicy','2025-01-25'),
(26,26,26,5,'Very spicy Andhra meals','2025-01-26'),
(27,27,27,4,'Affordable sandwiches','2025-01-27'),
(28,28,28,4,'Chinese food was tasty','2025-01-28'),
(29,29,29,5,'Authentic Gujarati cuisine','2025-01-29'),
(30,30,30,5,'Loved the Kerala meals','2025-01-30'),
(31,31,31,3,'Food delivery was delayed','2025-02-01'),
(32,32,32,4,'Good sweets and desserts','2025-02-02'),
(33,33,33,4,'Cafe coffee was nice','2025-02-03'),
(34,34,34,5,'Best Punjabi grill in town','2025-02-04'),
(35,35,35,4,'Biryani quantity was great','2025-02-05'),
(36,36,36,4,'Simple and tasty meals','2025-02-06'),
(37,37,37,3,'Average local cuisine','2025-02-07'),
(38,38,38,4,'Cafe snacks were fresh','2025-02-08'),
(39,39,39,5,'Street food tasted authentic','2025-02-09'),
(40,40,40,4,'South Indian meals were good','2025-02-10'),
(41,41,41,5,'Luxury dining experience','2025-02-11'),
(42,42,42,4,'Good North Indian food','2025-02-12'),
(43,43,43,5,'Amazing Hyderabadi flavors','2025-02-13'),
(44,44,44,4,'Chaat was crispy and tasty','2025-02-14'),
(45,45,45,5,'Andhra spice level perfect','2025-02-15'),
(46,46,46,3,'Food arrived late','2025-02-16'),
(47,47,47,4,'Traditional Banaras dishes','2025-02-17'),
(48,48,48,4,'Fast food was satisfying','2025-02-18'),
(49,49,49,5,'Cafe ambience and food excellent','2025-02-19'),
(50,50,50,5,'Authentic Bengali meals','2025-02-20');

select * from customers;
select * from restaurants;
select *from delivery_partners;
select *from menu_items;
select *from orders;
select *from reviews;
select *from payments;
commit;

# customer analysis
select count(customer_id), city  as total_customers from customers
group by city;

select full_name, loyalty_points from customers
where loyalty_points >300;

select c.customer_id, c.full_name, o.final_amount
from customers c
join orders o
on c.customer_id = o.customer_id
order by final_amount desc
limit 10;

select c.customer_id, c.full_name, c.signup_date, o.order_status
from customers c
join orders o
on c.customer_id = o. customer_id
where o.order_id is null;

select avg(loyalty_points), city from customers
group by city;

select count(customer_id), status from customers
where status='active'
union
select count(customer_id), status from customers
where status='inactive';

# resturant analysis
select rs.restaurant_id, rs.restaurant_name, re.rating
from restaurants rs
join reviews re
on rs.restaurant_id = re.restaurant_id
order by rating desc
limit 5;

select rs.restaurant_id, rs.restaurant_name, o.delivery_time
from restaurants rs
join orders o
on rs.restaurant_id= o.restaurant_id
where o.delivery_time < '25';

select cuisine, avg(cost_for_two) from restaurants 
group by cuisine;

select count(restaurant_id), city from restaurants
group by city;

select cuisine, restaurant_name from restaurants 
where cuisine = 'biryani';

select rs.restaurant_name, rs.average_rating, re.rating
from restaurants rs
join reviews re
on rs.restaurant_id= re.restaurant_id
where rating > (select avg(average_rating) from restaurants);

#orders analysis
select o.order_id, o.order_date, o.order_status, p.payment_date
from orders o
join payments p
on o.order_id = p.order_id
where (o.order_date = p.payment_date) and o.order_status = 'delivered';

select sum(final_amount) as total_revenue from orders;
select avg(total_amount) as avg_order_value from orders;
SELECT MAX(final_amount) AS highest_order_value FROM orders;
SELECT SUM(discount) AS total_discount FROM orders;
select order_id,delivery_time from orders
where delivery_time < 20;
SELECT MONTH(order_date) AS month, SUM(final_amount) AS total_sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;

SELECT payment_mode,COUNT(*) AS total_transactions
FROM payments
GROUP BY payment_mode
ORDER BY total_transactions DESC;

SELECT payment_mode,SUM(amount_paid) AS total_revenue
FROM payments
WHERE payment_status = 'Success'
GROUP BY payment_mode
ORDER BY total_revenue DESC;

SELECT * FROM payments
WHERE payment_status IN ('Failed', 'Pending');

SELECT payment_mode, AVG(amount_paid) AS avg_payment_amount
FROM payments
GROUP BY payment_mode
ORDER BY avg_payment_amount DESC;

SELECT payment_mode,COUNT(*) AS total_transactions,
ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM payments),2) AS usage_percentage
FROM payments
GROUP BY payment_mode
ORDER BY usage_percentage DESC;

# delivery partener analysis
select d.partner_name,o.order_status from delivery_partners d
join orders o 
on d.partner_id= o.partner_id
where o.order_status= 'delivered'
limit 5;

select city, avg(rating) from delivery_partners
group by city;

select partner_name, rating from delivery_partners
having rating > 4.5;

select partner_name, status from delivery_Partners
where status = 'busy';

select p.partner_id, avg(o.delivery_time)
from delivery_partners p
join orders o 
on o.partner_id = p.partner_id
group by partner_id;

#reviews and ratings
SELECT r.restaurant_name, AVG(re.rating) AS average_rating
FROM restaurants r
JOIN reviews re
ON r.restaurant_id = re.restaurant_id
GROUP BY r.restaurant_name
ORDER BY average_rating DESC;

SELECT city,restaurant_name,revenue,
RANK() OVER(PARTITION BY city ORDER BY revenue DESC) AS revenue_rank
FROM (SELECT r.city,r.restaurant_name,SUM(o.final_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.city, r.restaurant_name) t;

SELECT *
FROM (SELECT c.city,c.full_name,SUM(o.final_amount) AS total_spent,RANK() OVER(PARTITION BY c.city ORDER BY SUM(o.final_amount) DESC) AS rnk
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city, c.full_name) t
WHERE rnk <= 3;

SELECT DATE(order_date) AS order_day,
SUM(final_amount) AS daily_sales,
SUM(SUM(final_amount)) OVER(ORDER BY DATE(order_date)) AS running_total
FROM orders
GROUP BY DATE(order_date);


SELECT cuisine,MAX(final_amount) AS highest_order
FROM (SELECT r.cuisine, o.final_amount
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id) t
GROUP BY cuisine;

SELECT city,restaurant_name,revenue,
AVG(revenue) OVER(PARTITION BY city) AS city_avg_sales
FROM (SELECT r.city,r.restaurant_name,SUM(o.final_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.city, r.restaurant_name
) t;

WITH customer_spending AS (
SELECT c.customer_id,c.full_name,c.city,SUM(o.final_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name, c.city),
city_avg AS (SELECT city,AVG(total_spent) AS avg_spent
FROM customer_spending
GROUP BY city
)
SELECT cs.*
FROM customer_spending cs
JOIN city_avg ca
ON cs.city = ca.city
WHERE cs.total_spent > ca.avg_spent;

WITH ratings AS (SELECT restaurant_id,review_date,rating,
LAG(rating) OVER(PARTITION BY restaurant_id ORDER BY review_date) AS prev_rating
FROM reviews
)
SELECT *
FROM ratings
WHERE rating < prev_rating;


WITH monthly_sales AS (SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
COUNT(order_id) AS total_orders,
SUM(final_amount) AS revenue,
AVG(final_amount) AS avg_order_value
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT *
FROM monthly_sales;


WITH customer_orders AS (SELECT customer_id,order_date,COUNT(order_id) OVER(PARTITION BY customer_id ORDER BY order_date) AS cumulative_orders
FROM orders)
SELECT *
FROM customer_orders;

SELECT restaurant_name,average_rating
FROM restaurants
WHERE average_rating >
(SELECT AVG(average_rating) FROM restaurants);

SELECT c.full_name,
SUM(o.final_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING SUM(o.final_amount) >
(SELECT AVG(customer_total)
FROM (SELECT SUM(final_amount) AS customer_total FROM orders
GROUP BY customer_id) t);

SELECT restaurant_name,revenue
FROM (SELECT r.restaurant_name,SUM(o.final_amount) AS revenue,DENSE_RANK() OVER(ORDER BY SUM(o.final_amount) DESC) AS rnk
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name) t
WHERE rnk = 2;


SELECT partner_name,total_deliveries
FROM delivery_partners
WHERE total_deliveries >
(SELECT AVG(total_deliveries)FROM delivery_partners);

SELECT r.cuisine, SUM(o.final_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.cuisine
ORDER BY revenue DESC;

SELECT r.city,AVG(o.final_amount) AS avg_order_value
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.city
ORDER BY avg_order_value DESC;

SELECT r.restaurant_name,SUM(o.discount) AS total_discount
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_discount DESC;

SELECT 
CASE
WHEN o.discount = 0 THEN 'No Discount'
WHEN o.discount <= 50 THEN 'Low Discount'
ELSE 'High Discount'
END AS discount_category,
AVG(re.rating) AS avg_rating
FROM orders o
JOIN reviews re
ON o.order_id = re.order_id
GROUP BY discount_category;

SELECT r.restaurant_name,SUM(o.final_amount) AS revenue,AVG(re.rating) AS avg_rating
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
JOIN reviews re
ON o.order_id = re.order_id
GROUP BY r.restaurant_name
HAVING revenue > 500
AND avg_rating < 4;


SELECT c.full_name,COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.full_name
ORDER BY total_orders DESC;


SELECT city,COUNT(customer_id) AS repeat_customers
FROM (SELECT c.city,c.customer_id,COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
oN c.customer_id = o.customer_id
GROUP BY c.city, c.customer_id
HAVING COUNT(o.order_id) > 1) t
GROUP BY city
ORDER BY repeat_customers DESC;

SELECT p.payment_mode, COUNT(*) AS usage_count
FROM payments p
JOIN orders o
ON p.order_id = o.order_id
WHERE o.final_amount >
(SELECT AVG(final_amount) FROM orders)
GROUP BY p.payment_mode
ORDER BY usage_count DESC;

SELECT r.cuisine,
COUNT(o.order_id) AS total_orders
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.cuisine
ORDER BY total_orders DESC;

SELECT 
ROUND(COUNT(DISTINCT CASE WHEN total_orders > 1 THEN customer_id END)* 100.0 /COUNT(DISTINCT customer_id),2) AS retention_rate
FROM (SELECT customer_id,COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id) t;


SELECT 
CASE
WHEN o.delivery_time <= 20 THEN 'Fast'
WHEN o.delivery_time <= 30 THEN 'Medium'
ELSE 'Slow'
END AS delivery_speed, AVG(re.rating) AS avg_rating
FROM orders o
JOIN reviews re
ON o.order_id = re.order_id
GROUP BY delivery_speed;

SELECT r.city,AVG(o.delivery_time) AS avg_delivery_time
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.city
ORDER BY avg_delivery_time;


SELECT dp.partner_name,AVG(o.delivery_time) AS avg_delivery_time
FROM delivery_partners dp
JOIN orders o
ON dp.partner_id = o.partner_id
GROUP BY dp.partner_name
ORDER BY avg_delivery_time;


SELECT AVG(delivery_time) AS weekend_avg_delivery
FROM orders
WHERE DAYNAME(order_date) IN ('Saturday', 'Sunday');