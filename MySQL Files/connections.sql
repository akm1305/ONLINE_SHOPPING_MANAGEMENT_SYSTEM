SELECT
    CUSTOMER.first_name,
    CUSTOMER.last_name,
    ORDERS.order_id,
    ORDERS.order_date,
    ORDERS.total_amount,
    PAYMENT.payment_method,
    PAYMENT.payment_status
FROM CUSTOMER
JOIN ORDERS
ON CUSTOMER.customer_id = ORDERS.customer_id
JOIN PAYMENT
ON ORDERS.order_id = PAYMENT.order_id;

SELECT
    PRODUCT.product_id,
    PRODUCT.product_name,
    INVENTORY.quantity,
    INVENTORY.last_updated
FROM PRODUCT
JOIN INVENTORY
ON PRODUCT.product_id = INVENTORY.product_id;

SELECT
    COUNT(*) AS Total_Orders,
    SUM(total_amount) AS Total_Order_Value,
    AVG(total_amount) AS Average_Order_Value
FROM ORDERS;

SELECT
    SUM(quantity) AS Total_Stock,
    COUNT(*) AS Total_Products,
    AVG(quantity) AS Average_Stock
FROM INVENTORY;

SELECT
    PRODUCT.product_name,
    INVENTORY.quantity
FROM PRODUCT
JOIN INVENTORY
ON PRODUCT.product_id = INVENTORY.product_id
WHERE INVENTORY.quantity < 25;

SELECT
    order_status,
    COUNT(*) AS Total_Orders,
    SUM(total_amount) AS Total_Amount
FROM ORDERS
GROUP BY order_status;

SELECT
    CATEGORY.category_name,
    COUNT(PRODUCT.product_id) AS Total_Products,
    AVG(PRODUCT.price) AS Average_Price
FROM CATEGORY
JOIN PRODUCT
ON CATEGORY.category_id = PRODUCT.category_id
GROUP BY CATEGORY.category_name;

SELECT
    MONTH(order_date) AS Sales_Month,
    YEAR(order_date) AS Sales_Year,
    COUNT(*) AS Total_Orders,
    SUM(total_amount) AS Monthly_Sales
FROM ORDERS
GROUP BY YEAR(order_date), MONTH(order_date);

EXPLAIN
SELECT *
FROM PRODUCT
WHERE product_name = 'Laptop';
