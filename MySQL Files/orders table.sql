CREATE TABLE ORDERS (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id)
);

DESCRIBE ORDERS;

INSERT INTO ORDERS
(order_id, customer_id, order_date, total_amount, order_status)
VALUES
(1001, 1, '2026-11-01', 55000.00, 'Delivered'),
(1002, 2, '2026-11-05', 25000.00, 'Delivered'),
(1003, 3, '2026-11-10', 800.00, 'Shipped'),
(1004, 4, '2026-11-15', 2000.00, 'Processing'),
(1005, 5, '2026-11-20', 600.00, 'Delivered');

SELECT * FROM ORDERS;

SELECT
    CUSTOMER.first_name,
    CUSTOMER.last_name,
    ORDERS.order_id,
    ORDERS.total_amount,
    ORDERS.order_status
FROM CUSTOMER
JOIN ORDERS
ON CUSTOMER.customer_id = ORDERS.customer_id;