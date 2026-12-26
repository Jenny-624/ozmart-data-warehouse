-- BISM7233 A1 | OzMart Retail Data Warehouse
-- Recovered verbatim from the original project report; duplicate text copies removed.
-- SQL Server T-SQL. Not rerun against the backup.

-- 01. Highest-revenue customer age group in each state
SELECT 
    state_name,
    age_group,
    total_revenue
FROM
(
    SELECT 
        s.state_name,
        CASE 
            WHEN c.age < 20 THEN 'Under 20'
            WHEN c.age BETWEEN 20 AND 39 THEN '20-39'
            WHEN c.age BETWEEN 40 AND 59 THEN '40-59'
            WHEN c.age BETWEEN 60 AND 79 THEN '60-79'
            ELSE '80+'
        END AS age_group,
        SUM(f.revenue) AS total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY s.state_name
            ORDER BY SUM(f.revenue) DESC
        ) AS rn
    FROM dbo.sale f
    JOIN dbo.customer c
        ON f.customer_key = c.customer_key
    JOIN dbo.state s
        ON f.state_key = s.state_key
    GROUP BY 
        s.state_name,
        CASE 
            WHEN c.age < 20 THEN 'Under 20'
            WHEN c.age BETWEEN 20 AND 39 THEN '20-39'
            WHEN c.age BETWEEN 40 AND 59 THEN '40-59'
            WHEN c.age BETWEEN 60 AND 79 THEN '60-79'
            ELSE '80+'
        END
) t
WHERE rn = 1
ORDER BY state_name;

-- 02. Top five product categories by sales quantity in each state
SELECT 
    state_name,
    category_name,
    total_quantity_sold,
    category_rank
FROM
(
    SELECT 
        s.state_name,
        p.category_name,
        SUM(f.quantity_sold) AS total_quantity_sold,
        ROW_NUMBER() OVER (
            PARTITION BY s.state_name
            ORDER BY SUM(f.quantity_sold) DESC
        ) AS category_rank
    FROM dbo.sale f
    JOIN dbo.product p
        ON f.product_key = p.product_key
    JOIN dbo.state s
        ON f.state_key = s.state_key
    GROUP BY 
        s.state_name,
        p.category_name
) t
WHERE category_rank <= 5
ORDER BY state_name, category_rank;

-- 03. Top five NSW suppliers by annual sales quantity
SELECT 
    sales_year,
    seller_name,
    total_quantity_sold,
    supplier_rank
FROM
(
    SELECT 
        d.[year] AS sales_year,
        se.[name] AS seller_name,
        SUM(f.quantity_sold) AS total_quantity_sold,
        ROW_NUMBER() OVER (
            PARTITION BY d.[year]
            ORDER BY SUM(f.quantity_sold) DESC
        ) AS supplier_rank
    FROM dbo.sale f
    JOIN dbo.seller se
        ON f.seller_key = se.seller_key
    JOIN dbo.[date] d
        ON f.date_key = d.date_key
    JOIN dbo.state s
        ON f.state_key = s.state_key
    WHERE s.state_name = 'New South Wales'
    GROUP BY 
        d.[year],
        se.[name]
) t
WHERE supplier_rank <= 5
ORDER BY sales_year, supplier_rank;
