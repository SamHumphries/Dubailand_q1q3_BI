CREATE OR REPLACE VIEW dld.monthly_sales_by_area AS
SELECT
    UPPER(TRIM(area_en)) AS area_en,
    EXTRACT(MONTH FROM instance_date) AS month_num,
    TO_CHAR(instance_date, 'FMMonth') AS month_name,
    COUNT(*) AS transaction_volume,
    SUM(trans_value) AS total_value
FROM dld.transactions
WHERE group_en = 'Sales'
  AND prop_type_en IN ('Building', 'Unit')
GROUP BY UPPER(TRIM(area_en)), month_num, month_name
ORDER BY area_en, month_num;
