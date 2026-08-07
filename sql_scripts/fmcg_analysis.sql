select * from supermarket_sales
 limit 5;


-- calculates high-level business performance metrics (KPIs) across  entire company.
USE Portfolio;

SELECT 
    COUNT(DISTINCT Invoice_ID) AS total_transactions,
    SUM(Units) AS total_units_sold,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(SUM(Margin), 2) AS total_profit,
    ROUND((SUM(Margin) / SUM(Revenue)) * 100, 2) AS overall_margin_pct,
    ROUND(AVG(Revenue), 2) AS avg_basket_value
FROM supermarket_sales;




-- Category & Brand Profitability Matrix

SELECT 
    Category,
    Brand,
    SUM(Units) AS units_sold,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(SUM(Margin), 2) AS total_profit,
    ROUND((SUM(Margin) / SUM(Revenue)) * 100, 2) AS margin_pct
FROM supermarket_sales
GROUP BY Category, Brand
ORDER BY total_revenue DESC;


-- Inventory Stock-Out & Reorder Alert 

SELECT 
    City,
    Store_Format,
    Category,
    Brand,
    Stock_On_Hand,
    Reorder_Level,
    Lead_Time_Days,
    CASE 
        WHEN Stock_On_Hand <= Reorder_Level THEN 'CRITICAL: Reorder Now'
        WHEN Stock_On_Hand <= (Reorder_Level * 1.25) THEN 'WARNING: Low Stock'
        ELSE 'Healthy'
    END AS inventory_status
FROM supermarket_sales
WHERE Stock_On_Hand <= (Reorder_Level * 1.25)
ORDER BY Stock_On_Hand ASC;



-- analyze sales, transaction count, and average order value (AOV) by Channel and Loyalty Status:

USE Portfolio;

SELECT 
    Channel,
    Store_Format,
    Loyalty_Flag,
    COUNT(DISTINCT Invoice_ID) AS total_orders,
    SUM(Units) AS total_units_sold,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(AVG(Revenue), 2) AS avg_order_value,
    ROUND((SUM(Margin) / SUM(Revenue)) * 100, 2) AS margin_pct
FROM supermarket_sales
GROUP BY Channel, Store_Format, Loyalty_Flag
ORDER BY total_revenue DESC;




-- Customer Demographics & Purchasing Patterns


USE Portfolio;

SELECT 
    Customer_Age,
    Customer_Gender,
    Category,
    COUNT(DISTINCT Invoice_ID) AS total_orders,
    SUM(Units) AS total_units_sold,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(AVG(Revenue), 2) AS avg_basket_value
FROM supermarket_sales
GROUP BY Customer_Age, Customer_Gender, Category
ORDER BY   total_revenue  DESC;









