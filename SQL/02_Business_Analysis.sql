-- Dubai Real Estate | Business analysis on raw records
-- Counts represent rows; AVG excludes NULL prices. No quality exclusions applied.
USE Sales;
GO
-- Monthly sales performance
SELECT YEAR(instance_date) AS sales_year, MONTH(instance_date) AS sales_month,
 COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value,
 CAST(AVG(price_aed) AS DECIMAL(18,2)) AS average_transaction_value
FROM dbo.DubaiSales_Raw GROUP BY YEAR(instance_date), MONTH(instance_date)
ORDER BY sales_year, sales_month;
-- Top-ranked months (ties retained)
;WITH Monthly AS (
 SELECT YEAR(instance_date) AS sales_year, MONTH(instance_date) AS sales_month,
 COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value
 FROM dbo.DubaiSales_Raw GROUP BY YEAR(instance_date), MONTH(instance_date)
), Ranked AS (
 SELECT *, RANK() OVER (ORDER BY total_sales_value DESC) AS sales_rank FROM Monthly
)
SELECT * FROM Ranked WHERE sales_rank <= 10 ORDER BY sales_rank, sales_year, sales_month;
-- Month-over-month growth: compare only consecutive calendar months
;WITH Monthly AS (
 SELECT DATEFROMPARTS(YEAR(instance_date),MONTH(instance_date),1) AS month_start,
 COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value
 FROM dbo.DubaiSales_Raw WHERE instance_date IS NOT NULL
 GROUP BY YEAR(instance_date), MONTH(instance_date)
), Previous AS (
 SELECT *, LAG(month_start) OVER (ORDER BY month_start) AS previous_month,
 LAG(total_sales_value) OVER (ORDER BY month_start) AS previous_sales,
 LAG(total_transactions) OVER (ORDER BY month_start) AS previous_transactions
 FROM Monthly
)
SELECT *, CASE WHEN DATEDIFF(month,previous_month,month_start)=1 THEN
 (total_sales_value-previous_sales)*100.0/NULLIF(previous_sales,0) END AS sales_growth_percentage,
 CASE WHEN DATEDIFF(month,previous_month,month_start)=1 THEN
 (total_transactions-previous_transactions)*100.0/NULLIF(previous_transactions,0) END AS transaction_growth_percentage
FROM Previous WHERE month_start >= '20250101' AND month_start < '20250301' ORDER BY month_start;
-- Top 10 areas by sales value
;WITH AreaSales AS (
 SELECT area_name_en, COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value,
 AVG(price_aed) AS average_sales_value FROM dbo.DubaiSales_Raw GROUP BY area_name_en
)
SELECT TOP (10) RANK() OVER (ORDER BY total_sales_value DESC) AS sales_rank, *
FROM AreaSales ORDER BY total_sales_value DESC, area_name_en;
-- Property type performance and contribution
;WITH PropertySales AS (
 SELECT property_type_label, COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value,
 AVG(price_aed) AS average_sales_value FROM dbo.DubaiSales_Raw GROUP BY property_type_label
), OverallSales AS (SELECT SUM(total_sales_value) AS overall_sales FROM PropertySales)
SELECT RANK() OVER (ORDER BY p.total_sales_value DESC) AS property_type_rank,
 p.*, o.overall_sales, p.total_sales_value*100.0/NULLIF(o.overall_sales,0) AS sales_contribution_percentage
FROM PropertySales p CROSS JOIN OverallSales o ORDER BY property_type_rank;
-- Parking availability by property type
SELECT property_type_label, COUNT(*) AS total_transactions,
 SUM(CASE WHEN has_parking='TRUE' THEN 1 ELSE 0 END) AS parking_available,
 SUM(CASE WHEN has_parking='FALSE' THEN 1 ELSE 0 END) AS parking_unavailable,
 SUM(CASE WHEN has_parking IS NULL THEN 1 ELSE 0 END) AS parking_unknown,
 SUM(CASE WHEN has_parking NOT IN ('TRUE','FALSE') THEN 1 ELSE 0 END) AS parking_unexpected
FROM dbo.DubaiSales_Raw GROUP BY property_type_label;
