---- VALIDATION FOR PRIMARY KEY -----

SELECT
	'customers' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(customer_id) AS non_null_values,
	COUNT(DISTINCT customer_id) AS unique_values,
	COUNT(*) - COUNT(customer_id) AS null_values,
	COUNT(customer_id) - COUNT(DISTINCT customer_id) AS duplicate_values
FROM customers

UNION ALL

SELECT
	'orders' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(order_id) AS non_null_values,
	COUNT(DISTINCT order_id) AS unique_values,
	COUNT(*) - COUNT(order_id) AS null_values,
	COUNT(order_id) - COUNT(DISTINCT order_id) AS duplicate_values
FROM orders

UNION ALL

SELECT
	'products' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(product_id) AS non_null_values,
	COUNT(DISTINCT product_id) AS unique_values,
	COUNT(*) - COUNT(product_id) AS null_values,
	COUNT(product_id) - COUNT(DISTINCT product_id) AS duplicate_values
FROM products

UNION ALL

SELECT
	'sellers' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(seller_id) AS non_null_values,
	COUNT(DISTINCT seller_id) AS unique_values,
	COUNT(*) - COUNT(seller_id) AS null_values,
	COUNT(seller_id) - COUNT(DISTINCT seller_id) AS duplicate_values
FROM sellers

UNION ALL

SELECT
	'order_reviews' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(review_id) AS non_null_values,
	COUNT(DISTINCT review_id) AS unique_values,
	COUNT(*) - COUNT(review_id) AS null_values,
	COUNT(review_id) - COUNT(DISTINCT review_id) AS duplicate_values
FROM order_reviews

UNION ALL

SELECT
	'category_translation' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(product_category_name) AS non_null_values,
	COUNT(DISTINCT product_category_name) AS unique_values,
	COUNT(*) - COUNT(product_category_name) AS null_values,
	COUNT(product_category_name) - COUNT(DISTINCT product_category_name) AS duplicate_values
FROM category_translation

UNION ALL

SELECT
	'order_items' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(order_id) AS non_null_values,
	COUNT(DISTINCT order_id) AS unique_values,
	COUNT(*) - COUNT(order_id) AS null_values,
	COUNT(order_id) - COUNT(DISTINCT (order_id,order_item_id)) AS duplicate_values
FROM order_items


UNION ALL

SELECT
	'order_payment' AS table_name,
	COUNT(*) AS total_rows,
	COUNT(order_id) AS non_null_values,
	COUNT(DISTINCT order_id) AS unique_values,
	COUNT(*) - COUNT(payment_sequential) AS null_values,
	COUNT(payment_sequential) - COUNT(DISTINCT (order_id, payment_sequential)) AS duplicate_values
FROM order_payment;

--***-----------------------------------------------------------------------------------------------------------***--

----- VALIDAION FOR FOREIGN KEY -----

-- 1. customers -> orders
SELECT
    'orders.customer_id -> customers.customer_id' AS relationship,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE o.customer_id IS NULL) AS null_values,
    COUNT(*) FILTER (
        WHERE o.customer_id IS NOT NULL
        AND c.customer_id IS NULL
    ) AS orphan_records
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id

UNION ALL

-- 2. orders -> order_items
SELECT
    'order_items.order_id -> orders.order_id',
    COUNT(*),
    COUNT(*) FILTER (WHERE oi.order_id IS NULL),
    COUNT(*) FILTER (
        WHERE oi.order_id IS NOT NULL
        AND o.order_id IS NULL
    )
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id

UNION ALL

-- 3. orders -> order_payment
SELECT
    'order_payment.order_id -> orders.order_id',
    COUNT(*),
    COUNT(*) FILTER (WHERE op.order_id IS NULL),
    COUNT(*) FILTER (
        WHERE op.order_id IS NOT NULL
        AND o.order_id IS NULL
    )
FROM order_payment op
LEFT JOIN orders o
    ON op.order_id = o.order_id

UNION ALL

-- 4. orders -> order_reviews
SELECT
    'order_reviews.order_id -> orders.order_id',
    COUNT(*),
    COUNT(*) FILTER (WHERE r.order_id IS NULL),
    COUNT(*) FILTER (
        WHERE r.order_id IS NOT NULL
        AND o.order_id IS NULL
    )
FROM order_reviews r
LEFT JOIN orders o
    ON r.order_id = o.order_id

UNION ALL

-- 5. products -> order_items
SELECT
    'order_items.product_id -> products.product_id',
    COUNT(*),
    COUNT(*) FILTER (WHERE oi.product_id IS NULL),
    COUNT(*) FILTER (
        WHERE oi.product_id IS NOT NULL
        AND p.product_id IS NULL
    )
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id

UNION ALL

-- 6. sellers -> order_items
SELECT
    'order_items.seller_id -> sellers.seller_id',
    COUNT(*),
    COUNT(*) FILTER (WHERE oi.seller_id IS NULL),
    COUNT(*) FILTER (
        WHERE oi.seller_id IS NOT NULL
        AND s.seller_id IS NULL
    )
FROM order_items oi
LEFT JOIN sellers s
    ON oi.seller_id = s.seller_id

UNION ALL

-- 7. category_translation -> products
SELECT
    'products.product_category_name -> category_translation.product_category_name',
    COUNT(*),
    COUNT(*) FILTER (WHERE p.product_category_name IS NULL),
    COUNT(*) FILTER (
        WHERE p.product_category_name IS NOT NULL
        AND ct.product_category_name IS NULL
    )
FROM products p
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name;

