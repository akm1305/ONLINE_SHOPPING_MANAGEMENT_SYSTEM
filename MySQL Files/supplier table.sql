CREATE TABLE SUPPLIER (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200)
);
DESCRIBE SUPPLIER;

INSERT INTO SUPPLIER
(supplier_id, supplier_name, email, phone, address)
VALUES
(1, 'Tech World', 'tech@gmail.com', '9876500001', 'Delhi'),
(2, 'Fashion Hub', 'fashion@gmail.com', '9876500002', 'Mumbai'),
(3, 'Shoe Point', 'shoe@gmail.com', '9876500003', 'Jaipur'),
(4, 'Book House', 'book@gmail.com', '9876500004', 'Pune'),
(5, 'Home Needs', 'home@gmail.com', '9876500005', 'Chandigarh');

SELECT * FROM SUPPLIER;