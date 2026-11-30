CREATE TABLE CUSTOMER (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200)
);customer

DESCRIBE CUSTOMER;

INSERT INTO CUSTOMER
(customer_id, first_name, last_name, email, phone, address)
VALUES
(1, 'Akash', 'Sharma', 'akash@gmail.com', '9876543210', 'Delhi'),
(2, 'Rahul', 'Verma', 'rahul@gmail.com', '9876543211', 'Mumbai'),
(3, 'Priya', 'Singh', 'priya@gmail.com', '9876543212', 'Jaipur'),
(4, 'Neha', 'Gupta', 'neha@gmail.com', '9876543213', 'Pune'),
(5, 'Aman', 'Kumar', 'aman@gmail.com', '9876543214', 'Chandigarh');

SELECT * FROM CUSTOMER;