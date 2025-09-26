CREATE DATABASE ecommerce;
USE ecommerce;

SELECT * FROM fashion;

-- Get all season from winter
SELECT product_id, brand, season
FROM fashion
WHERE season = 'Winter';

-- Average price by category
SELECT category, AVG(current_price) AS avg_price
FROM fashion
GROUP BY category
ORDER BY avg_price DESC;

-- Count items per brand
SELECT brand, COUNT(*) AS total_products
FROM fashion
GROUP BY brand
ORDER BY total_products DESC;


-- Products
CREATE TABLE products AS
SELECT product_id, category, brand, season, size, color
FROM fashion;

-- Pricing
CREATE TABLE pricing AS
SELECT product_id, original_price, markdown_percentage,
       current_price, purchase_date, stock_quantity, customer_rating, is_returned, return_reason
FROM fashion;

-- INNER JOIN: Only matching rows
SELECT p.product_id, p.brand, pr.current_price, pr.purchase_date
FROM products p
INNER JOIN pricing pr ON p.product_id = pr.product_id;

-- LEFT JOIN: All products, even if pricing info missing
SELECT p.product_id, p.brand, pr.current_price
FROM products p
LEFT JOIN pricing pr ON p.product_id = pr.product_id;

-- RIGHT JOIN: All pricing records, even if product details missing
SELECT p.product_id, pr.current_price, pr.purchase_date
FROM products p
RIGHT JOIN pricing pr ON p.product_id = pr.product_id;


-- SUBQUERIES
-- Products above the average price
SELECT product_id, brand, current_price
FROM fashion
WHERE current_price > (SELECT AVG(current_price) FROM fashion);

-- Brands with total stock value > 3,000
SELECT brand
FROM fashion
GROUP BY brand
HAVING SUM(stock_quantity * current_price) > 3000;

-- AGGREGATE FUNCTIONS
-- Total inventory value
SELECT SUM(stock_quantity * current_price) AS total_inventory_value
FROM fashion;

-- Average customer rating per brand
SELECT brand, AVG(customer_rating) AS avg_rating
FROM fashion
GROUP BY brand
ORDER BY avg_rating DESC;

-- Highest and lowest priced product
SELECT MAX(current_price) AS max_price, MIN(current_price) AS min_price
FROM fashion;


-- VIEWS FOR ANALYSIS
-- View: Brand performance summary
CREATE VIEW brand_performance AS
SELECT brand,
       COUNT(*) AS total_products,
       AVG(current_price) AS avg_price,
       AVG(customer_rating) AS avg_rating,
       SUM(stock_quantity * current_price) AS total_stock_value
FROM fashion
GROUP BY brand;

-- Use the view
SELECT * FROM brand_performance WHERE avg_rating >= 2.5;


-- OPTIMIZE QUERIES WITH INDEXES
-- Index on brand (for brand-based queries)
CREATE INDEX idx_brand ON fashion(brand(50));

-- Index on category + current_price (for filtering/sorting)
CREATE INDEX idx_category_price ON fashion(category(50), current_price);

-- Index on purchase_date (for date filtering)
CREATE INDEX idx_purchase_date ON fashion(purchase_date(50));