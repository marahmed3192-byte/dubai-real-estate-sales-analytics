-- Dubai Real Estate | Data quality profiling (read-only)
USE Sales;
GO
-- Baseline record counts
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT transaction_id) AS distinct_transactions FROM dbo.DubaiSales_Raw;
-- 1. Missing mandatory values
SELECT SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS missing_transaction_id,
       SUM(CASE WHEN instance_date IS NULL THEN 1 ELSE 0 END) AS missing_instance_date,
       SUM(CASE WHEN price_aed IS NULL THEN 1 ELSE 0 END) AS missing_price_aed
FROM dbo.DubaiSales_Raw;
-- 2. Duplicate non-null transaction identifiers
SELECT transaction_id, COUNT(*) AS record_count FROM dbo.DubaiSales_Raw
WHERE transaction_id IS NOT NULL GROUP BY transaction_id HAVING COUNT(*) > 1;
-- 3. Nonpositive prices
SELECT transaction_id, price_aed FROM dbo.DubaiSales_Raw WHERE price_aed <= 0;
-- 4. Nonpositive property areas
SELECT transaction_id, area_sqm FROM dbo.DubaiSales_Raw WHERE area_sqm <= 0;
-- 5. Future transaction dates
SELECT transaction_id, instance_date FROM dbo.DubaiSales_Raw WHERE instance_date > GETDATE();
-- 6-10. Missing descriptive attributes
SELECT SUM(CASE WHEN NULLIF(TRIM(area_name_en), '') IS NULL THEN 1 ELSE 0 END) AS missing_area,
       SUM(CASE WHEN NULLIF(TRIM(project_name), '') IS NULL THEN 1 ELSE 0 END) AS missing_project,
       SUM(CASE WHEN NULLIF(TRIM(building_name), '') IS NULL THEN 1 ELSE 0 END) AS missing_building,
       SUM(CASE WHEN NULLIF(TRIM(property_type_label), '') IS NULL THEN 1 ELSE 0 END) AS missing_property_type,
       SUM(CASE WHEN NULLIF(TRIM(rooms_bucket), '') IS NULL THEN 1 ELSE 0 END) AS missing_room_category
FROM dbo.DubaiSales_Raw;
-- 11. Historical dates requiring review (business threshold)
SELECT transaction_id, instance_date FROM dbo.DubaiSales_Raw WHERE instance_date < '20000101';
-- 12. Parking value validation (text source)
SELECT transaction_id, has_parking FROM dbo.DubaiSales_Raw WHERE has_parking NOT IN ('TRUE','FALSE');
SELECT DISTINCT has_parking FROM dbo.DubaiSales_Raw;
-- 13. Pre-registration value profiling
SELECT DISTINCT is_pre_registration FROM dbo.DubaiSales_Raw;
SELECT MAX(instance_date) AS latest_transaction_date FROM dbo.DubaiSales_Raw;
