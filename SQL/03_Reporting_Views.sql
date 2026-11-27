-- Dubai Real Estate | Reusable reporting views
USE Sales;
GO
CREATE OR ALTER VIEW dbo.vw_MonthlySalesSummary AS
SELECT YEAR(instance_date) AS sales_year, MONTH(instance_date) AS sales_month,
 COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value,
 AVG(price_aed) AS average_transaction_value
FROM dbo.DubaiSales_Raw GROUP BY YEAR(instance_date), MONTH(instance_date);
GO
CREATE OR ALTER VIEW dbo.vw_PropertyTypeSummary AS
WITH PropertySales AS (
 SELECT property_type_label, COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value,
 AVG(price_aed) AS average_sales_value FROM dbo.DubaiSales_Raw GROUP BY property_type_label
), OverallSales AS (SELECT SUM(total_sales_value) AS overall_sales FROM PropertySales)
SELECT RANK() OVER (ORDER BY p.total_sales_value DESC) AS property_type_rank,
 p.property_type_label, p.total_transactions, p.total_sales_value, p.average_sales_value,
 o.overall_sales, p.total_sales_value*100.0/NULLIF(o.overall_sales,0) AS sales_contribution_percentage
FROM PropertySales p CROSS JOIN OverallSales o;
GO
CREATE OR ALTER VIEW dbo.vw_PropertyTypeSummary_Recent AS
WITH PropertySales AS (
 SELECT property_type_label, COUNT(*) AS total_transactions, SUM(price_aed) AS total_sales_value,
 AVG(price_aed) AS average_sales_value FROM dbo.DubaiSales_Raw WHERE instance_date >= '20200101'
 GROUP BY property_type_label
), OverallSales AS (SELECT SUM(total_sales_value) AS overall_sales FROM PropertySales)
SELECT RANK() OVER (ORDER BY p.total_sales_value DESC) AS property_type_rank,
 p.property_type_label, p.total_transactions, p.total_sales_value, p.average_sales_value,
 o.overall_sales, p.total_sales_value*100.0/NULLIF(o.overall_sales,0) AS sales_contribution_percentage
FROM PropertySales p CROSS JOIN OverallSales o;
GO
CREATE OR ALTER VIEW dbo.vw_sales_details AS
SELECT instance_date, property_type_label, price_aed, transaction_id, area_name_en
FROM dbo.DubaiSales_Raw;
GO
-- Validation queries
SELECT * FROM dbo.vw_MonthlySalesSummary ORDER BY sales_year, sales_month;
SELECT * FROM dbo.vw_PropertyTypeSummary ORDER BY property_type_rank;
SELECT * FROM dbo.vw_PropertyTypeSummary_Recent ORDER BY property_type_rank;
SELECT SUM(total_transactions) AS total_transactions, SUM(total_sales_value) AS total_sales_value
FROM dbo.vw_MonthlySalesSummary WHERE sales_year >= 2020;
SELECT TOP (100) * FROM dbo.vw_sales_details;
SELECT 'Raw Table' AS source, COUNT(*) AS total_rows FROM dbo.DubaiSales_Raw
UNION ALL
SELECT 'New View', COUNT(*) FROM dbo.vw_sales_details;
