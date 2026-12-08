-- Checking composite key eligibility
SELECT
	COUNT(*) AS total_rows,
	COUNT(DISTINCT (review_id, order_id)) AS unique_combinations,
	COUNT(*) - COUNT(DISTINCT (review_id, order_id)) AS duplicate_combinations
FROM order_reviews

-- Checking Null Values
SELECT 
	COUNT(*) FILTER (WHERE review_id IS NULL) AS null_review_ids,
	COUNT(*) FILTER (WHERE order_id IS NULL) AS null_review_ids
FROM order_reviews