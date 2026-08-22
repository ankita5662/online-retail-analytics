-- ===================================
-- PROJECT 1: SQL Business Queries
-- Online Retail Dataset (UCI)
-- ===================================

-- Query 1: Total revenue, total orders, unique customers
SELECT 
    ROUND(SUM("TotalPrice")::numeric, 2) AS total_revenue,
    COUNT(DISTINCT "InvoiceNo") AS total_orders,
    COUNT(DISTINCT "CustomerID") AS unique_customers
FROM sales;


-- Query 2: Monthly revenue trend
-- Query 2: Monthly revenue trend
SELECT 
    TO_CHAR("InvoiceDate", 'YYYY-MM') AS month,
    ROUND(SUM("TotalPrice")::numeric, 2) AS monthly_revenue,
    COUNT(DISTINCT "InvoiceNo") AS orders
FROM sales
GROUP BY TO_CHAR("InvoiceDate", 'YYYY-MM')
ORDER BY month;

-- Query 3: Top 10 products by revenue
SELECT 
    "StockCode",
    "Description",
    ROUND(SUM("TotalPrice")::numeric, 2) AS total_revenue,
    SUM("Quantity") AS total_units_sold
FROM sales
GROUP BY "StockCode", "Description"
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 4: Top 10 customers by total spend
SELECT 
    "CustomerID",
    "Country",
    ROUND(SUM("TotalPrice")::numeric, 2) AS total_spend,
    COUNT(DISTINCT "InvoiceNo") AS total_orders
FROM sales
WHERE "CustomerID" IS NOT NULL
GROUP BY "CustomerID", "Country"
ORDER BY total_spend DESC
LIMIT 10;

-- Query 5: Revenue by country
SELECT 
    "Country",
    ROUND(SUM("TotalPrice")::numeric, 2) AS total_revenue,
    COUNT(DISTINCT "CustomerID") AS unique_customers,
    COUNT(DISTINCT "InvoiceNo") AS total_orders
FROM sales
GROUP BY "Country"
ORDER BY total_revenue DESC;

-- Query 6: RFM Segmentation using window functions
WITH customer_rfm AS (
    SELECT 
        "CustomerID",
        MAX("InvoiceDate") AS last_purchase_date,
        COUNT(DISTINCT "InvoiceNo") AS frequency,
        ROUND(SUM("TotalPrice")::numeric, 2) AS monetary
    FROM sales
    WHERE "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
),
rfm_scored AS (
    SELECT 
        "CustomerID",
        last_purchase_date,
        frequency,
        monetary,
        NTILE(4) OVER (ORDER BY last_purchase_date DESC) AS recency_score,
        NTILE(4) OVER (ORDER BY frequency ASC) AS frequency_score,
        NTILE(4) OVER (ORDER BY monetary ASC) AS monetary_score
    FROM customer_rfm
)
SELECT 
    "CustomerID",
    last_purchase_date,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score,
    (recency_score + frequency_score + monetary_score) AS rfm_total,
    CASE 
        WHEN (recency_score + frequency_score + monetary_score) >= 10 THEN 'Champions'
        WHEN (recency_score + frequency_score + monetary_score) >= 7 THEN 'Loyal Customers'
        WHEN (recency_score + frequency_score + monetary_score) >= 4 THEN 'At Risk'
        ELSE 'Lost Customers'
    END AS customer_segment
FROM rfm_scored
ORDER BY rfm_total DESC
LIMIT 20;