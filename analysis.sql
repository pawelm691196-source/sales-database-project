SELECT SUM(quantity * unit_price) AS total_revenue
	FROM order_items;

SELECT
    p.product_name,
    	SUM(oi.quantity * oi.unit_price) AS revenue
	FROM order_items oi
		INNER JOIN products p 
			ON oi.product_id = p.product_id
		GROUP BY p.product_name
		ORDER BY revenue DESC;

SELECT
    c.first_name,
    c.last_name,
    	SUM(oi.quantity * oi.unit_price) AS total_spent
	FROM customers c
		LEFT JOIN orders o 
			ON c.customer_id = o.customer_id
		LEFT JOIN order_items oi 
			ON o.order_id = oi.order_id
		GROUP BY c.first_name, c.last_name
		ORDER BY total_spent DESC;

SELECT
    p.category,
    	SUM(oi.quantity * oi.unit_price) AS revenue
	FROM order_items oi
		INNER JOIN products p 
			ON oi.product_id = p.product_id
		GROUP BY p.category
		ORDER BY revenue DESC;