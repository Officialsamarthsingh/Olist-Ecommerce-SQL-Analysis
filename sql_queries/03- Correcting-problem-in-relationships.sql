-- Indentifying orphan records in relationship 
-- between (produtct.product_category_name -> category_translation.product_category_name.
SELECT
	p.product_id,
	p.product_category_name
FROM products p
LEFT JOIN category_translation ct
	ON p.product_category_name =
ct.product_category_name
WHERE p.product_category_name IS NOT NULL
AND ct.product_category_name IS NULL;

----------------------------------------------------------------------------------------------------------------------

--- Finding orphan records exact number
SELECT
	product_category_name,
	COUNT(*) AS product_count
FROM products 
WHERE product_category_name IN (
	'pc_gamer',
	'portateis_cozinha_e_preparadores_de_alimentos'
)
GROUP BY product_category_name;

----------------------------------------------------------------------------------------------------------------------

-- Checking translation tables structure
SELECT
	column_name,
	data_type,
	is_nullable
FROM information_schema.columns
WHERE table_name = 'category_translation'
ORDER BY ordinal_position;

----------------------------------------------------------------------------------------------------------------------

-- Inserting missing categories
INSERT INTO category_translation(
	product_category_name,
	product_category_name_english
)
SELECT DISTINCT
	p.product_category_name,
	NULL
FROM products p
WHERE p.product_category_name IS NOT NULL
AND NOT EXISTS(
	SELECT 1
	FROM category_translation ct
	WHERE ct.product_category_name = 
p.product_category_name
);

-- Revalidating relationship
SELECT
    'products.product_category_name -> category_translation.product_category_name' AS relationship,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE p.product_category_name IS NULL) AS null_values,
    COUNT(*) FILTER (
        WHERE p.product_category_name IS NOT NULL
        AND ct.product_category_name IS NULL
    ) AS orphan_records
FROM products p
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name;

