INSERT INTO customers 
	VALUES
		(1, 'Anna', 'Jantar', 'Poznań', '2026-01-15'),
		(2, 'Krzysztof', 'Krawczyk', 'Katowice', '2025-09-20'),
		(3, 'Irena', 'Jarocka', 'Bydgoszcz', '2024-03-05');

INSERT INTO products 
	VALUES
		(1, 'Laptop', 'Elektronika', 3500.00),
		(2, 'Myszka', 'Elektronika', 80.00),
		(3, 'Biurko', 'Meble', 700.00);

INSERT INTO orders 
	VALUES
		(1, 1, '2024-04-01'),
		(2, 2, '2024-04-03'),
		(3, 1, '2024-04-10');

INSERT INTO order_items 
	VALUES
		(2, 1, 2, 2, 80.00),
		(1, 1, 1, 1, 3500.00),
		(3, 2, 3, 1, 700.00),
		(4, 3, 2, 1, 80.00);