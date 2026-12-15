-- Fictional sample data. Explicit IDs make the relationships easy to follow.
INSERT INTO customers (customer_id, full_name, email, city, created_at) VALUES
    (1, 'Asha Nair', 'asha@example.test', 'Bengaluru', '2024-10-04'),
    (2, 'Rohan Mehta', 'rohan@example.test', 'Mumbai', '2024-10-19'),
    (3, 'Mira Shah', 'mira@example.test', 'Pune', '2024-11-02'),
    (4, 'Arjun Rao', 'arjun@example.test', 'Hyderabad', '2024-11-15'),
    (5, 'Leela Das', 'leela@example.test', 'Kolkata', '2024-12-01'),
    (6, 'Kabir Sen', 'kabir@example.test', 'Delhi', '2025-01-08')
ON CONFLICT (customer_id) DO NOTHING;

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
    (1, 'Wireless Mouse', 'Accessories', 799.00),
    (2, 'Mechanical Keyboard', 'Accessories', 2499.00),
    (3, 'USB-C Hub', 'Accessories', 1599.00),
    (4, 'Desk Lamp', 'Home Office', 1299.00),
    (5, 'Notebook Set', 'Stationery', 349.00),
    (6, 'Water Bottle', 'Lifestyle', 599.00),
    (7, 'Laptop Stand', 'Home Office', 1899.00),
    (8, 'Webcam', 'Electronics', 3299.00)
ON CONFLICT (product_id) DO NOTHING;

INSERT INTO orders (order_id, customer_id, ordered_at, status, sales_channel) VALUES
    (1001, 1, '2025-01-05 10:15:00+05:30', 'completed', 'web'),
    (1002, 2, '2025-01-09 16:40:00+05:30', 'shipped', 'mobile'),
    (1003, 3, '2025-01-18 12:05:00+05:30', 'cancelled', 'web'),
    (1004, 1, '2025-02-02 09:30:00+05:30', 'completed', 'marketplace'),
    (1005, 4, '2025-02-11 19:10:00+05:30', 'completed', 'web'),
    (1006, 5, '2025-02-24 14:25:00+05:30', 'pending', 'mobile'),
    (1007, 2, '2025-03-03 11:50:00+05:30', 'shipped', 'web'),
    (1008, 3, '2025-03-09 08:20:00+05:30', 'completed', 'mobile'),
    (1009, 1, '2025-03-21 17:00:00+05:30', 'completed', 'web'),
    (1010, 6, '2025-03-28 13:35:00+05:30', 'cancelled', 'marketplace'),
    (1011, 4, '2025-04-04 10:00:00+05:30', 'completed', 'mobile'),
    (1012, 5, '2025-04-12 15:45:00+05:30', 'paid', 'web'),
    (1013, 2, '2025-04-19 18:05:00+05:30', 'completed', 'marketplace'),
    (1014, 6, '2025-04-25 12:30:00+05:30', 'pending', 'mobile')
ON CONFLICT (order_id) DO NOTHING;

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1001, 1, 1, 799.00), (1001, 5, 2, 349.00),
    (1002, 2, 1, 2499.00), (1002, 6, 1, 599.00),
    (1003, 8, 1, 3299.00),
    (1004, 3, 1, 1599.00), (1004, 5, 1, 349.00),
    (1005, 4, 1, 1299.00), (1005, 7, 1, 1899.00),
    (1006, 6, 2, 599.00),
    (1007, 1, 2, 799.00), (1007, 3, 1, 1599.00),
    (1008, 8, 1, 3299.00), (1008, 5, 3, 349.00),
    (1009, 2, 1, 2499.00), (1009, 7, 1, 1899.00),
    (1010, 4, 1, 1299.00),
    (1011, 3, 1, 1599.00), (1011, 6, 1, 599.00),
    (1012, 5, 4, 349.00),
    (1013, 1, 1, 799.00), (1013, 8, 1, 3299.00),
    (1014, 7, 1, 1899.00)
ON CONFLICT (order_id, product_id) DO NOTHING;

-- Keep identity sequences above the explicit sample IDs for later inserts.
SELECT setval(pg_get_serial_sequence('customers', 'customer_id'), (SELECT max(customer_id) FROM customers));
SELECT setval(pg_get_serial_sequence('products', 'product_id'), (SELECT max(product_id) FROM products));
SELECT setval(pg_get_serial_sequence('orders', 'order_id'), (SELECT max(order_id) FROM orders));

