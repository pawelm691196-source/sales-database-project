CREATE TABLE customers (
	customer_id integer PRIMARY KEY,
	first_name TEXT,
	last_name TEXT,
	city Text,
	registration_date DATE 
);

CREATE TABLE products (
	product_id integer PRIMARY KEY,
	product_name TEXT,
	category TEXT,
	price DECIMAL (10,2)
);

CREATE TABLE orders (
	order_id integer PRIMARY KEY,
	customer_id integer,
	order_date DATE,
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
	order_item_id INTEGER PRIMARY KEY,
	order_id INTEGER,
	product_id INTEGER,
	quantity INTEGER,
	unit_price DECIMAL (10,2)
);