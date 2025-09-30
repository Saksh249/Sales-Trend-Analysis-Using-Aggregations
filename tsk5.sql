USE Ecommerce_SQL_Database;

SELECT 
    YEAR(OrderDate) AS order_year,
    MONTH(OrderDate) AS order_month,
    COUNT(DISTINCT OrderID) AS total_orders
FROM orders
WHERE OrderDate IS NOT NULL
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY order_year, order_month;

SELECT 
    YEAR(OrderDate) AS order_year,
    MONTH(OrderDate) AS order_month,
    COUNT(DISTINCT OrderID) AS total_orders
FROM orders
WHERE OrderDate IS NOT NULL AND YEAR(OrderDate) = 2024
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY order_month;

SELECT 
    YEAR(COALESCE(OrderDate, '2000-01-01')) AS order_year,
    MONTH(COALESCE(OrderDate, '2000-01-01')) AS order_month,
    COUNT(DISTINCT OrderID) AS total_orders
FROM orders
GROUP BY YEAR(COALESCE(OrderDate, '2000-01-01')), 
         MONTH(COALESCE(OrderDate, '2000-01-01'))
ORDER BY order_year, order_month;

SELECT 
    YEAR(OrderDate) AS order_year,
    MONTH(OrderDate) AS order_month,
    COUNT(DISTINCT OrderID) AS total_orders
FROM orders
WHERE OrderDate IS NOT NULL
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY total_orders DESC
LIMIT 5;
