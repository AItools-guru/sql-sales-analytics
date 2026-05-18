CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    region      TEXT NOT NULL CHECK (region IN ('North','South','East','West')),
    segment     TEXT NOT NULL CHECK (segment IN ('Enterprise','SMB','Startup')),
    first_purchase_date TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    name       TEXT NOT NULL,
    category   TEXT NOT NULL CHECK (category IN ('Software','Hardware','Services')),
    unit_price REAL NOT NULL
);

CREATE TABLE IF NOT EXISTS sales_reps (
    rep_id INTEGER PRIMARY KEY,
    name   TEXT NOT NULL,
    region TEXT NOT NULL CHECK (region IN ('North','South','East','West'))
);

CREATE TABLE IF NOT EXISTS orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    product_id  INTEGER NOT NULL REFERENCES products(product_id),
    rep_id      INTEGER NOT NULL REFERENCES sales_reps(rep_id),
    order_date  TEXT NOT NULL,
    quantity    INTEGER NOT NULL,
    discount_pct REAL NOT NULL DEFAULT 0
);
