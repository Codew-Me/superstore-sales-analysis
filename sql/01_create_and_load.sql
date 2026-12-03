-- 01_create_and_load.sql
-- Creates the orders table and loads the Superstore Sales CSV.
-- Run from the project folder:  psql -U postgres -d superstore -f sql/01_create_and_load.sql

DROP TABLE IF EXISTS superstore_orders;

CREATE TABLE superstore_orders (
    row_id               INT PRIMARY KEY,
    order_id             INT,
    order_date           DATE,
    order_priority       TEXT,
    order_quantity       INT,
    sales                NUMERIC(12, 2),
    discount             NUMERIC(4, 2),
    ship_mode            TEXT,
    profit               NUMERIC(12, 2),
    unit_price           NUMERIC(10, 2),
    shipping_cost        NUMERIC(10, 2),
    customer_name        TEXT,
    province             TEXT,
    region               TEXT,
    customer_segment     TEXT,
    product_category     TEXT,
    product_sub_category TEXT,
    product_name         TEXT,
    product_container    TEXT,
    product_base_margin  NUMERIC(4, 2),
    ship_date            DATE
);

-- Dates in the file are written month/day/year
SET datestyle = 'ISO, MDY';

\copy superstore_orders FROM 'data/superstore_sales.csv' WITH (FORMAT csv, HEADER true)

-- Fix a spelling mistake in the source data
UPDATE superstore_orders SET region = 'Prairie' WHERE region = 'Prarie';

-- Checks
SELECT COUNT(*) AS rows_loaded,
       COUNT(DISTINCT order_id) AS orders,
       MIN(order_date) AS first_order,
       MAX(order_date) AS last_order,
       SUM(CASE WHEN product_base_margin IS NULL THEN 1 ELSE 0 END) AS missing_base_margin
FROM superstore_orders;
