-- SQLite. Run first, then: python load_data.py
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  row_id INTEGER PRIMARY KEY,
  order_key TEXT NOT NULL, order_id TEXT NOT NULL,
  order_date TEXT NOT NULL CHECK (order_date = date(order_date)),
  ship_date TEXT CHECK (ship_date IS NULL OR ship_date >= order_date),
  ship_mode TEXT NOT NULL, order_priority TEXT,
  customer_id TEXT NOT NULL, customer_name TEXT NOT NULL,
  segment TEXT NOT NULL CHECK (segment IN ('Consumer','Corporate','Home Office')),
  city TEXT, state TEXT, country TEXT, market TEXT, region TEXT NOT NULL,
  product_id TEXT NOT NULL, product_name TEXT NOT NULL,
  category TEXT NOT NULL, sub_category TEXT NOT NULL,
  sales REAL NOT NULL CHECK (sales >= 0),
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  discount REAL NOT NULL CHECK (discount BETWEEN 0 AND 1),
  profit REAL NOT NULL, shipping_cost REAL CHECK (shipping_cost >= 0)
);
