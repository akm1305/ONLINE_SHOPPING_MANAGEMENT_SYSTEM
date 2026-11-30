CREATE TABLE PRODUCT (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),
    description VARCHAR(200),
    FOREIGN KEY (category_id) REFERENCES CATEGORY(category_id)
);

DESCRIBE PRODUCT;

INSERT INTO PRODUCT
(product_id, product_name, category_id, price, description)
VALUES
(101, 'Laptop', 1, 55000.00, 'High performance laptop'),
(102, 'Smartphone', 1, 25000.00, 'Android smartphone'),
(103, 'T-Shirt', 2, 800.00, 'Cotton casual T-shirt'),
(104, 'Running Shoes', 3, 2000.00, 'Comfortable sports shoes'),
(105, 'Database Book', 4, 600.00, 'Book for learning DBMS');

SELECT * FROM PRODUCT;

SELECT
    PRODUCT.product_name,
    CATEGORY.category_name,
    PRODUCT.price
FROM PRODUCT
JOIN CATEGORY
ON PRODUCT.category_id = CATEGORY.category_id;

CREATE INDEX idx_product_name ON PRODUCT(product_name);
SHOW INDEX FROM PRODUCT;

EXPLAIN
SELECT *
FROM PRODUCT
WHERE product_name = 'Laptop';