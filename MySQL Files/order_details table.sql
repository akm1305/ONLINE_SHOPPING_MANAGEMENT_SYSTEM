CREATE TABLE ORDER_DETAILS (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES ORDERS(order_id),
    FOREIGN KEY (product_id) REFERENCES PRODUCT(product_id)
);

DESCRIBE ORDER_DETAILS;

INSERT INTO ORDER_DETAILS
(order_detail_id, order_id, product_id, quantity, price)
VALUES
(1, 1001, 101, 1, 55000.00),
(2, 1002, 102, 1, 25000.00),
(3, 1003, 103, 1, 800.00),
(4, 1004, 104, 1, 2000.00),
(5, 1005, 105, 1, 600.00);

SELECT * FROM ORDER_DETAILS;

SELECT
    ORDER_DETAILS.order_id,
    PRODUCT.product_name,
    ORDER_DETAILS.quantity,
    ORDER_DETAILS.price
FROM ORDER_DETAILS
JOIN PRODUCT
ON ORDER_DETAILS.product_id = PRODUCT.product_id;