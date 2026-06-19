-- Customers
SELECT * FROM customers;

-- Orders
SELECT * FROM orders;

-- Order Items
SELECT * FROM order_items;

-- Payments
SELECT * FROM payments;

-- Metadata
SELECT * FROM etl_metadata;

-- Parent Child Join Query

SELECT
    c.customer_name,
    o.order_id,
    oi.product_name,
    p.payment_method
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN payments p
ON o.order_id = p.order_id;

-- Record Counts

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM payments;