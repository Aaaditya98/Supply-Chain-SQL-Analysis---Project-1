-- Total revenue of products sold using aggregator function

SELECT
SUM "Sales" AS "Total Revenue"
FROM SCM_Project;

-- Top 10 products using aggregation 

SELECT 
"Product Name",
SUM(Sales) AS Revenue
FROM SCM_Project
GROUP BY "Product Name"
ORDER BY Revenue DESC
LIMIT 10;

-- Showcasing delivery delay as a percentage of total deliveries using subquery

SELECT
"Delivery Status"
ROUND(Count (*)*100.0 / (SELECT COUNT(*) FROM SCM_Project),2) AS Percentage
FROM SCM_Project
GROUP BY "Delivery Status";

-- Region and Sales
-- Region wise average order value 

SELECT 
Market,
ROUND(AVG(Sales),2) AS " Avg Order Value"
FROM SCM_Project
GROUP BY Market
ORDER BY " Avg Order Value" DESC;

-- Top 5 categories by revenue

SELECT 
"Category Name",
ROUND(SUM(Sales),2) AS Revenue
FROM SCM_Project
GROUP BY "Category Name"
ORDER BY Revenue DESC
LIMIT 5;

-- Top 3 categories by quantity

SELECT
"Category Name",
COUNT(*) AS "Total Orders"
FROM SCM_Project
GROUP BY "Category Name"
ORDER BY "Total Orders" DESC
LIMIT 3;

-- Monthly revenue trend using substr function

SELECT 
    substr("order date (DateOrders)", 
           instr("order date (DateOrders)", '/') + 1, 
           instr(substr("order date (DateOrders)", instr("order date (DateOrders)", '/') + 1), '/') - 1
    ) AS month,
    
    substr("order date (DateOrders)", 
           instr("order date (DateOrders)", '/') + 
           instr(substr("order date (DateOrders)", instr("order date (DateOrders)", '/') + 1), '/') + 1, 
           4
    ) AS year,

    ROUND(SUM(Sales), 2) AS Revenue

FROM SCM_Project
GROUP BY year, month
ORDER BY year, CAST(month AS INTEGER);

-- Product Level Analysis
-- Top 10 products sold by quantity

SELECT 
"Category Name",
COUNT(*) AS "Total Orders"
FROM SCM_Project
GROUP BY "Category Name"
ORDER BY "Total Orders" DESC
LIMIT 10; 

-- Product categorization on the basis of per unit cost i.e (high revenue but low quantites sold)

SELECT 
"Product Name",
SUM(Sales) AS Total_Sales,
SUM ("Order Item Quantity") AS Total_Qty,
SUM(Sales) / SUM("Order Item Quantity") AS Per_unit_cost
FROM SCM_Project
GROUP BY "Product Name"
Order BY Per_unit_cost DESC
LIMIT 10;

-- Average sales per product

SELECT
"Product Name",
ROUND(AVG(Sales),2) AS "Average Sales"
FROM SCM_Project
GROUP BY "Product Name"
ORDER BY "Average Sales" DESC
LIMIT 15;

-- Products with high sales volatility for inventory planning

SELECT
 "Product Name",
ROUND(MAX(Sales),2) AS " Max Sales",
ROUND(MIN(Sales),2) AS "Min Sales"
ROUND(MAX(Sales)-MIN(Sales),2) AS Volatility
FROM SCM_Project
GROUP BY "Product Name"
ORDER BY Volatility DESC
LIMIT 10;

-- Customer Focused Analysis
-- Identifying loyal customers by order frequency

SELECT
"Customer Fname", "Custome Lname",
COUNT(DISTINCT "Order Id") AS "Total Orders"
FROM SCM_Project
GROUP BY "Customer Fname", "Custome Lname"
ORDER BY "Total Orders" DESC
LIMIT 10;

-- Find high value customers by average transaction size

SELECT
"Customer Fname", "Custome Lname",
ROUND(SUM(Sales)*1.0/COUNT(DISTINCT "Order Id"),2) AS "Avg Order Value"
FROM SCM_Project
GROUP BY "Customer Fname", "Custome Lname",
ORDER BY "Avg Order Value" DESC
LIMIT 10;

-- Customer segmentation based on order value
SELECT
"Customer Fname", "Custome Lname",
SUM(Sales) AS "Total Revenue"
CASE 
	WHEN SUM(Sales) > 5000 THEN 'High Value'
	WHEN SUM(Sales) BETWEEN 2000 AND 5000 THEN 'Mid Value'
	ELSE 'Low Value'
END AS "Customer Segments"
FROM SCM_Project
GROUP BY "Customer Fname", "Custome Lname";

-- Analyzing delivery performance impact based on revenue

SELECT 
"Delivery Status",
COUNT(*) AS "Total Orders",
ROUND(AVG(Sales),2) AS "Avg Sales"
FROM SCM_Project
GROUP BY "Delivery Status"
ORDER BY "Avg Sales" DESC;

-- Identify geographic regions with delivery challenges

SELECT 
"Order Country",
ROUND(COUNT(DISTINCT CASE
		WHEN "Delivery Status" = 'Late delivery'
		THEN "Order Id"
		END)*100.0/COUNT(DISTINCT "Order Id"),2)
	AS "Late Delivery Percent"
FROM SCM_Project
GROUP BY "Order Country"
ORDER BY "Late Delivery Percent" DESC;

-- Comparing shipping method reliability and on-time performance

SELECT
"Shipping Mode",
COUNT( DISTINCT CASE
	WHEN("Delivery Status") = "Late delivery"
	THEN "Order Id"
END AS "late Orders",
COUNT(DISTINCT "Order Id") AS "Total Orders",
ROUND(COUNT(DISTINCT CASE
		WHEN ("Delivery Status") = "Late delivery"
		THEN "Order Id"
	END)*100.0/COUNT(DISTINCT "Order Id"),2) AS Late_Percent
FROM SCM_Project
GROUP BY "Shipping Mode"
ORDER BY Late_Percent DESC;

-- Revenue impacts of delivery timeliness

SELECT
CASE
	WHEN "Delivery Status" = "Late delivery"
	THEN 'Late'
	ELSE 'On Time'
END AS Delivery_Type,
ROUND(AVG(Sales),2) AS "Avg Sales"
FROM SCM_Project
GROUP BY Delivery_Type
ORDER BY "Avg Sales" DESC;







































