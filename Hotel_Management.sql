CREATE DATABASE Hotel_Management;
USE Hotel_Management;
CREATE TABLE hotel(hotel_id INT PRIMARY KEY AUTO_INCREMENT,hotel_name VARCHAR(100),star_rating INT,phone VARCHAR(15),email VARCHAR(100),city VARCHAR(50),country VARCHAR(50));
CREATE TABLE branche(branch_id INT PRIMARY KEY AUTO_INCREMENT,hotel_id INT,branch_name VARCHAR(100),city VARCHAR(50),address VARCHAR(200),manager_name VARCHAR(100),FOREIGN KEY(hotel_id)REFERENCES hotel(hotel_id));
CREATE TABLE customer( customer_id INT PRIMARY KEY AUTO_INCREMENT,first_name VARCHAR(50),last_name VARCHAR(50),gender VARCHAR(10),phone VARCHAR(15),email VARCHAR(100),city VARCHAR(50),country VARCHAR(50));
CREATE TABLE room_types(room_type_id INT PRIMARY KEY AUTO_INCREMENT,room_type VARCHAR(30),capacity INT,price DECIMAL(10,2));
CREATE TABLE room(room_id INT PRIMARY KEY AUTO_INCREMENT,room_number VARCHAR(10),room_type VARCHAR(30),price DECIMAL(10,2),status VARCHAR(20),branch_id INT,FOREIGN KEY(branch_id)REFERENCES branche(branch_id));
CREATE TABLE reservation(reservation_id INT PRIMARY KEY AUTO_INCREMENT,customer_id INT,room_id INT,check_in DATE,check_out DATE,status VARCHAR(20),FOREIGN KEY(customer_id) REFERENCES customer(customer_id),FOREIGN KEY(room_id) REFERENCES rooms(room_id));
CREATE TABLE payments(payment_id INT PRIMARY KEY AUTO_INCREMENT,reservation_id INT,payment_date DATE,amount DECIMAL(10,2),payment_method VARCHAR(30),FOREIGN KEY(reservation_id) REFERENCES reservation(reservation_id));
CREATE TABLE departments(department_id INT PRIMARY KEY AUTO_INCREMENT,department_name VARCHAR(50));
CREATE TABLE employees(employee_id INT PRIMARY KEY AUTO_INCREMENT,employee_name VARCHAR(100),department_id INT,role_id INT,salary DECIMAL(10,2),phone VARCHAR(15),FOREIGN KEY(department_id)REFERENCES departments(department_id),FOREIGN KEY(role_id)REFERENCES roles(role_id));
CREATE TABLE staff(staff_id INT PRIMARY KEY AUTO_INCREMENT,staff_name VARCHAR(100),department VARCHAR(50),salary DECIMAL(10,2),shift_time VARCHAR(20));
CREATE TABLE amenities(amenity_id INT PRIMARY KEY AUTO_INCREMENT,amenity_name VARCHAR(50));
CREATE TABLE room_amenitie(room_amenity_id INT PRIMARY KEY AUTO_INCREMENT,room_id INT,amenity_id INT,FOREIGN KEY(room_id)REFERENCES room(room_id),FOREIGN KEY(amenity_id)REFERENCES amenities(amenity_id));
CREATE TABLE guests(guest_id INT PRIMARY KEY AUTO_INCREMENT,reservation_id INT,guest_name VARCHAR(100),age INT,gender VARCHAR(10),FOREIGN KEY(reservation_id)REFERENCES reservation(reservation_id));
CREATE TABLE booking_details(booking_detail_id INT PRIMARY KEY AUTO_INCREMENT,reservation_id INT,adults INT,children INT,nights INT,FOREIGN KEY(reservation_id)REFERENCES reservation(reservation_id));
CREATE TABLE invoices(invoice_id INT PRIMARY KEY AUTO_INCREMENT,reservation_id INT,invoice_date DATE,total_amount DECIMAL(10,2),tax DECIMAL(10,2),FOREIGN KEY(reservation_id)REFERENCES reservation(reservation_id));
CREATE TABLE refunds(refund_id INT PRIMARY KEY AUTO_INCREMENT,reservation_id INT,refund_amount DECIMAL(10,2),refund_date DATE,reason VARCHAR(100),FOREIGN KEY(reservation_id)REFERENCES reservation(reservation_id));
CREATE TABLE complaints(complaint_id INT PRIMARY KEY AUTO_INCREMENT,customer_id INT,complaint_type VARCHAR(50),description VARCHAR(255),status VARCHAR(20),FOREIGN KEY(customer_id)REFERENCES customer(customer_id));
CREATE TABLE reviews(review_id INT PRIMARY KEY AUTO_INCREMENT,customer_id INT,rating INT,review_text VARCHAR(255),review_date DATE,FOREIGN KEY(customer_id)REFERENCES customer(customer_id));
CREATE TABLE supplier(supplier_id INT PRIMARY KEY AUTO_INCREMENT,supplier_name VARCHAR(100),contact_person VARCHAR(100),phone VARCHAR(15),city VARCHAR(50),product_type VARCHAR(50));
CREATE TABLE inventory(item_id INT PRIMARY KEY AUTO_INCREMENT,item_name VARCHAR(100),category VARCHAR(50),quantity INT,price DECIMAL(10,2));

SELECT COUNT(*) FROM  guests;
SELECT * FROM customer;

SELECT * FROM room ORDER BY price DESC LIMIT 5;
SELECT * FROM room WHERE price BETWEEN 2000 AND 5000;
SELECT * FROM room WHERE status <> 'Booked';
SELECT * FROM customer WHERE first_name LIKE 'A%';
SELECT * FROM customer WHERE city LIKE '%a';
SELECT * FROM customer WHERE city IN ('Chicago','Dallas','New York');
SELECT * FROM hotel WHERE star_rating=5;
SELECT branch_name,manager_name FROM branche;
SELECT * FROM branche WHERE hotel_id=2;
SELECT * FROM room_types;
SELECT r.room_number,rt.room_type,rt.capacity,rt.price FROM room r JOIN room_types rt ON r.room_type=rt.room_type;
SELECT res.reservation_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,res.status FROM reservation res JOIN customer c ON res.customer_id=c.customer_id;
SELECT r.room_number,r.status FROM room r WHERE r.status='Booked';
SELECT * FROM payments WHERE amount>5000;
SELECT * FROM payments WHERE payment_method='UPI';
SELECT r.reservation_id,p.amount,p.payment_date FROM reservation r INNER JOIN payments p ON r.reservation_id=p.reservation_id;
SELECT * FROM customer WHERE email IS NOT NULL;
SELECT room_number,price FROM room ORDER BY price DESC;
SELECT employee_name,salary FROM employees ORDER BY salary DESC;
SELECT e.employee_name,d.department_name FROM employees e JOIN departments d ON e.department_id=d.department_id WHERE d.department_name='IT';
SELECT * FROM employees WHERE salary BETWEEN 30000 AND 70000;
SELECT department_name FROM departments;
SELECT amenity_name FROM amenities;
SELECT r.room_number,a.amenity_name FROM room_amenitie ra JOIN room r ON ra.room_id=r.room_id JOIN amenities a ON ra.amenity_id=a.amenity_id;
SELECT * FROM guests WHERE age>18;
SELECT reservation_id,adults,children FROM booking_details WHERE children>0;
SELECT * FROM booking_details WHERE nights>3;
SELECT invoice_id,total_amount,tax FROM invoices WHERE tax>0;
SELECT * FROM refunds WHERE refund_amount>1000;
SELECT * FROM complaints WHERE status='Pending';
SELECT * FROM reviews WHERE rating=5;
SELECT * FROM reviews ORDER BY review_date DESC;
SELECT * FROM supplier WHERE product_type='Food';
SELECT * FROM inventory ORDER BY quantity DESC;
SELECT * FROM inventory WHERE quantity<20;
SELECT * FROM inventory WHERE price>1000;
SELECT c.first_name,r.rating FROM customer c LEFT JOIN reviews r ON c.customer_id=r.customer_id;
SELECT h.hotel_name,b.branch_name FROM hotel h LEFT JOIN branche b ON h.hotel_id=b.hotel_id;
SELECT res.status,rm.room_number,rm.price FROM reservation res JOIN room rm ON res.room_id=rm.room_id;















