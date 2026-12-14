INSERT INTO customers (customer_id, name, city) VALUES
    (1, 'Arun Kumar',      'Chennai'),
    (2, 'Bhavya Shankar',  'Bengaluru'),
    (3, 'Charan Reddy',    'Hyderabad'),
    (4, 'Deepa Menon',     'Kochi'),
    (5, 'Eswar Pillai',    'Madurai'),
    (6, 'Fathima Ali',     'Chennai');

INSERT INTO products (product_id, name, category, price) VALUES
    (1, 'Laptop Pro 14',       'Electronics', 65000),
    (2, 'Wireless Mouse',      'Electronics',   899),
    (3, 'Mechanical Keyboard', 'Electronics',  2499),
    (4, 'Office Chair',        'Furniture',    7499),
    (5, 'Standing Desk',       'Furniture',   18999),
    (6, 'Notebook Pack',       'Stationery',    250),
    (7, 'Gel Pens',            'Stationery',    180),
    (8, 'Backpack',            'Accessories',  1499);

INSERT INTO orders (order_id, customer_id, order_date) VALUES
    (101, 1, '2026-01-05'),
    (102, 2, '2026-01-18'),
    (103, 3, '2026-02-02'),
    (104, 1, '2026-02-14'),
    (105, 4, '2026-02-27'),
    (106, 2, '2026-03-09'),
    (107, 3, '2026-03-21'),
    (108, 1, '2026-04-03'),
    (109, 4, '2026-04-16'),
    (110, 2, '2026-04-29');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (101, 1, 1, 65000),
    (101, 2, 1,   899),
    (102, 4, 1,  7499),
    (102, 6, 3,   250),
    (103, 5, 1, 18999),
    (104, 3, 1,  2499),
    (104, 7, 2,   180),
    (105, 8, 1,  1499),
    (106, 1, 1, 65000),
    (107, 2, 2,   899),
    (107, 6, 1,   250),
    (108, 4, 1,  7499),
    (108, 8, 1,  1499),
    (109, 3, 1,  2499),
    (110, 5, 1, 18999),
    (110, 7, 5,   180);
