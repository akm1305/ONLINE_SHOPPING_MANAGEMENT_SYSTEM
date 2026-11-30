CREATE TABLE CATEGORY (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100),
    description VARCHAR(200)
);

DESCRIBE CATEGORY;

INSERT INTO CATEGORY
(category_id, category_name, description)
VALUES
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Clothing', 'Men and women clothing'),
(3, 'Footwear', 'Shoes and sandals'),
(4, 'Books', 'Educational and general books'),
(5, 'Home Appliances', 'Appliances for home use');

SELECT * FROM CATEGORY;