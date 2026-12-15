/* ==========================================================
   JDBC MINI PROJECTS
   Name : Shruthi Mandal
   Technology : Java, JDBC, MySQL
   IDE : Eclipse
   Database : MySQL
   ========================================================== */
   
   
/* ==========================================================
PROJECT 1 : MOVIE TICKET BOOKING SYSTEM
========================================================== */

CREATE DATABASE movie_booking_db;
USE movie_booking_db;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_name VARCHAR(100) NOT NULL,
    language VARCHAR(50),
    duration INT
);
CREATE TABLE theaters (
    theater_id INT PRIMARY KEY AUTO_INCREMENT,
    theater_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE shows (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    theater_id INT,
    show_time VARCHAR(30),
    available_seats INT,
    
    FOREIGN KEY (movie_id)
    REFERENCES movies(movie_id),

    FOREIGN KEY (theater_id)
    REFERENCES theaters(theater_id)
);
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    show_id INT,
    seats_booked INT,
    total_amount DECIMAL(10,2),
    booking_date DATE,

    FOREIGN KEY (show_id)
    REFERENCES shows(show_id)
);
SHOW TABLES;

INSERT INTO movies(movie_name, language, duration)
VALUES
('Leo', 'Tamil', 165),
('Jailer', 'Tamil', 170),
('Kalki 2898 AD', 'Telugu', 180);

INSERT INTO theaters(theater_name, location)
VALUES
('PVR Orion Mall', 'Bangalore'),
('INOX Forum Mall', 'Bangalore');

INSERT INTO shows(movie_id, theater_id, show_time, available_seats)
VALUES
(1, 1, '10:00 AM', 100),
(2, 2, '02:00 PM', 120),
(3, 1, '06:00 PM', 150);

SELECT * FROM movies;
SELECT * FROM theaters;
SELECT * FROM shows;
SELECT * FROM bookings;

/* ==========================================================
PROJECT 2 : COMPLAINT MANAGEMENT SYSTEM
========================================================== */
CREATE DATABASE complaint_management_db;
USE complaint_management_db;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(200)
);
CREATE TABLE officers (
    officer_id INT PRIMARY KEY AUTO_INCREMENT,
    officer_name VARCHAR(100) NOT NULL,
    department VARCHAR(100)
);
CREATE TABLE complaints (
    complaint_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    officer_id INT,
    complaint_type VARCHAR(100),
    description VARCHAR(300),
    status VARCHAR(50),
    complaint_date DATE,
    resolution VARCHAR(300),

    FOREIGN KEY(user_id)
    REFERENCES users(user_id),

    FOREIGN KEY(officer_id)
    REFERENCES officers(officer_id)
);
INSERT INTO users(user_name,phone,address)
VALUES
('Shruthi','9876543210','Bangalore'),
('Ravi','9876543211','Raichur');
INSERT INTO officers(officer_name,department)
VALUES
('Kumar','Sanitation'),
('Suresh','Water Supply');

SELECT * FROM users;
SELECT * FROM officers;
SELECT * FROM complaints;


/* ==========================================================
PROJECT 3 : ONLINE FOOD ORDERING SYSTEM
========================================================== */
CREATE DATABASE food_ordering_db;
USE food_ordering_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(200)
);
CREATE TABLE menu (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    amount DECIMAL(10,2),

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY(item_id)
    REFERENCES menu(item_id)
);
INSERT INTO menu(item_name,price)
VALUES
('Burger',120),
('Pizza',250),
('Fried Rice',180),
('Noodles',150),
('Sandwich',100);
INSERT INTO customers(customer_name,phone,address)
VALUES
('Shruthi','9876543210','Bangalore'),
('Ravi','9876543211','Raichur');

SELECT * FROM customers;
SELECT * FROM menu;


/* ==========================================================
PROJECT 4 : EMPLOYEE LEAVE MANAGEMENT SYSTEM
========================================================== */
CREATE DATABASE employee_leave_db;
USE employee_leave_db;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE leave_balance (
    balance_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    total_leaves INT DEFAULT 12,
    leaves_taken INT DEFAULT 0,
    remaining_leaves INT DEFAULT 12,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE leave_requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    from_date DATE,
    to_date DATE,
    leave_type VARCHAR(50),
    reason VARCHAR(300),
    status VARCHAR(30) DEFAULT 'Pending',
    applied_date DATE,
    approved_by VARCHAR(100),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO employees(employee_name, department, phone)
VALUES
('Shruthi', 'IT', '9876543210'),
('Ravi', 'HR', '9876543211'),
('Anu', 'Finance', '9876543212');

INSERT INTO leave_balance(employee_id, total_leaves, leaves_taken, remaining_leaves)
VALUES
(1, 12, 2, 10),
(2, 12, 1, 11),
(3, 12, 0, 12);
INSERT INTO leave_balance
(employee_id,total_leaves,leaves_taken,remaining_leaves)
VALUES
(4,12,0,12);
select * from employees;
select * from leave_balance;
select * from leave_requests;

