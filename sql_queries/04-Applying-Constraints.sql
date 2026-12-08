---- Creating Primary Key ------

-- Customers
ALTER TABLE customers
ADD CONSTRAINT pk_customers
PRIMARY KEY (customer_id);

-- Orders
ALTER TABLE orders
ADD CONSTRAINT pk_orders
PRIMARY KEY (order_id);

-- Products
ALTER TABLE products
ADD CONSTRAINT pk_products
PRIMARY KEY (product_id);

-- Sellers
ALTER TABLE sellers
ADD CONSTRAINT pk_sellers
PRIMARY KEY (seller_id);

--Category translation
ALTER TABLE category_translation
ADD CONSTRAINT pk_category_translation
PRIMARY KEY (product_category_name);

-- Order Reviews
ALTER TABLE order_reviews
ADD CONSTRAINT pk_order_reviews
PRIMARY KEY (review_id, order_id);

-- Order Items
ALTER TABLE order_items
ADD CONSTRAINT pk_order_items
PRIMARY KEY (order_id, order_item_id);

-- Order Payment
ALTER TABLE order_payment
ADD CONSTRAINT pk_order_payment
PRIMARY KEY (order_id, payment_sequential);

---- Verifying created primary keys ------
SELECT
	tc.table_name,
	tc.constraint_name,
	tc.constraint_type
FROM information_schema.table_constraints tc
WHERE tc.constraint_type = 'PRIMARY KEY' 
AND tc.table_schema = 'public'
ORDER BY tc.table_name;

------------------------------------------------------------------------------------------------------------------------

--- Creating Foreign Key ---

-- Customers -> Orders
ALTER TABLE orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);


-- Orders -> Order_Items
ALTER TABLE order_items
ADD CONSTRAINT fk_orders_items_orders
FOREIGN KEY (order_id)
REFERENCES orders(order_id);


-- Orders -> Order_Payment
ALTER TABLE order_payment
ADD CONSTRAINT fk_orders_payments_orders
FOREIGN KEY (order_id)
REFERENCES orders(order_id);


-- Orders -> Order_Reviews
ALTER TABLE order_reviews
ADD CONSTRAINT fk_orders_reviews_orders
FOREIGN KEY (order_id)
REFERENCES orders(order_id);


-- Products -> Order_Items
ALTER TABLE order_items
ADD CONSTRAINT fk_orders_items_products
FOREIGN KEY (product_id)
REFERENCES products(product_id);


-- Sellers -> Orders_Items
ALTER TABLE order_items
ADD CONSTRAINT fk_orders_items_sellers
FOREIGN KEY (seller_id)
REFERENCES sellers(seller_id);


-- Category_Tranlation -> Products
ALTER TABLE products
ADD CONSTRAINT fk_products_category
FOREIGN KEY (product_category_name)
REFERENCES category_translation(product_category_name);


----- Varifying all Foreign-Key Constraints ------

SELECT 
	tc.table_name,
	tc.constraint_name,
	kcu.column_name,
	ccu.table_name AS referenced_table,
	ccu.column_name AS referenced_column
FROM information_schema.table_constraints tc 

JOIN information_schema.key_column_usage kcu
	ON tc.constraint_name = kcu.constraint_name
	AND tc.constraint_schema = kcu.constraint_schema

JOIN information_schema.constraint_column_usage ccu
	ON ccu.constraint_name = tc.constraint_name
	AND ccu.constraint_schema = tc.constraint_schema

WHERE tc.constraint_type = 'FOREIGN KEY'
AND tc.constraint_schema = 'public'

ORDER BY tc.table_name;
