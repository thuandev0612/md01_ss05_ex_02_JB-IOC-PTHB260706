CREATE DATABASE "SalesAnalysisDB";
CREATE SCHEMA IF NOT EXISTS sales;
CREATE TABLE sales.products (
                                product_id INT PRIMARY KEY,
                                product_name VARCHAR(100) NOT NULL,
                                category VARCHAR(50) NOT NULL
);

-- Tạo bảng orders
CREATE TABLE sales.orders (
                              order_id INT PRIMARY KEY,
                              product_id INT NOT NULL,
                              quantity INT NOT NULL,
                              total_price NUMERIC(10,2) NOT NULL,

                              FOREIGN KEY (product_id)
                                  REFERENCES sales.products(product_id)
);

INSERT INTO sales.products
(product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');

INSERT INTO sales.orders
(order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

SELECT
    p.product_name,
    SUM(o.total_price) AS total_revenue
FROM sales.products p
         INNER JOIN sales.orders o
                    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.total_price) = (
    SELECT MAX(product_revenue)
    FROM (
             SELECT SUM(total_price) AS product_revenue
             FROM sales.orders
             GROUP BY product_id
         ) AS revenue_table
);

SELECT
    p.category,
    SUM(o.total_price) AS total_revenue
FROM sales.products p
         INNER JOIN sales.orders o
                    ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;