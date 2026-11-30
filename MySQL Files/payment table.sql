CREATE TABLE PAYMENT (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES ORDERS(order_id)
);

DESCRIBE PAYMENT;

INSERT INTO PAYMENT
(payment_id, order_id, payment_date, payment_method, amount, payment_status)
VALUES
(1, 1001, '2026-11-01', 'UPI', 55000.00, 'Successful'),
(2, 1002, '2026-11-05', 'Card', 25000.00, 'Successful'),
(3, 1003, '2026-11-10', 'Cash', 800.00, 'Successful'),
(4, 1004, '2026-11-15', 'UPI', 2000.00, 'Pending'),
(5, 1005, '2026-11-20', 'Card', 600.00, 'Successful');

SELECT * FROM PAYMENT;

SELECT
    CUSTOMER.first_name,
    CUSTOMER.last_name,
    PAYMENT.order_id,
    PAYMENT.payment_method,
    PAYMENT.amount,
    PAYMENT.payment_status
FROM CUSTOMER
JOIN ORDERS
ON CUSTOMER.customer_id = ORDERS.customer_id
JOIN PAYMENT
ON ORDERS.order_id = PAYMENT.order_id;

SELECT SUM(amount) customerFROM PAYMENT;