CREATE TABLE INVENTORY (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES PRODUCT(product_id)
);

DESCRIBE INVENTORY;

INSERT INTO INVENTORY
(inventory_id, product_id, quantity, last_updated)
VALUES
(1, 101, 20, '2026-11-30'),
(2, 102, 30, '2026-11-30'),
(3, 103, 50, '2026-11-30'),
(4, 104, 25, '2026-11-30'),
(5, 105, 40, '2026-11-30');

SELECT * FROM INVENTORY;

SELECT
    PRODUCT.product_name,
    INVENTORY.quantity
FROM PRODUCT
JOIN INVENTORY
ON PRODUCT.product_id = INVENTORY.product_id;

SELECT SUM(quantity) FROM INVENTORY;