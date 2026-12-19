-- Marketing Business Analytics
-- SQL analysis queries
-- Table: marketing_business_analytics_50000
-- Database: marketing_analytics

USE marketing_analytics;

-- 1. Check total number of records
SELECT COUNT(*) AS total_records
FROM marketing_business_analytics_50000;

-- 2. Preview the data
SELECT *
FROM marketing_business_analytics_50000
LIMIT 10;

-- 3. Top 10 records by revenue
SELECT *
FROM marketing_business_analytics_50000
ORDER BY Revenue DESC
LIMIT 10;

-- 4. Channel-wise revenue
SELECT Channel, ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY Channel
ORDER BY total_revenue DESC;

-- 5. Channel-wise performance
SELECT
    Channel,
    SUM(Clicks) AS total_clicks,
    SUM(Conversions) AS total_conversions,
    ROUND(SUM(Ad_Spend), 2) AS total_ad_spend,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY Channel
ORDER BY total_revenue DESC;

-- 6. Return on Ad Spend (ROAS) by channel
SELECT
    Channel,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(SUM(Ad_Spend), 2) AS total_ad_spend,
    ROUND(SUM(Revenue) / NULLIF(SUM(Ad_Spend), 0), 2) AS roas
FROM marketing_business_analytics_50000
GROUP BY Channel
ORDER BY roas DESC;

-- 7. Paid Search revenue and conversions
SELECT
    Channel,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    SUM(Conversions) AS total_conversions
FROM marketing_business_analytics_50000
WHERE Channel = 'Paid Search'
GROUP BY Channel;

-- 8. Count Paid Search records with revenue greater than 100,000
SELECT COUNT(*) AS total_records
FROM marketing_business_analytics_50000
WHERE Channel = 'Paid Search'
  AND Revenue > 100000;

-- 9. Channels with total revenue greater than 500 million
SELECT
    Channel,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY Channel
HAVING SUM(Revenue) > 500000000
ORDER BY total_revenue DESC;

-- 10. Monthly revenue trend
SELECT
    DATE_FORMAT(Campaign_Date, '%Y-%m') AS campaign_month,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY DATE_FORMAT(Campaign_Date, '%Y-%m')
ORDER BY campaign_month;

-- 11. Region-wise revenue
SELECT
    Region,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY Region
ORDER BY total_revenue DESC;

-- 12. Top 5 campaigns by revenue
SELECT
    Campaign_Name,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY Campaign_Name
ORDER BY total_revenue DESC
LIMIT 5;

-- 13. Product-category revenue
SELECT
    Product_Category,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM marketing_business_analytics_50000
GROUP BY Product_Category
ORDER BY total_revenue DESC;
