CREATE OR REPLACE VIEW dld.sale_price_per_m2_by_area AS
WITH sale_prices AS (
    SELECT
        UPPER(TRIM(area_en)) AS area_en,
        ROUND(trans_value / actual_area, 2) AS price_per_area
    FROM dld.transactions
    WHERE group_en = 'Sales'
      AND prop_type_en IN ('Building', 'Unit')
)
SELECT
    area_en,
    MIN(price_per_area) AS min_price,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_per_area) AS median_price_per_area,
    ROUND(AVG(price_per_area), 2) AS avg_price,
    MAX(price_per_area) AS max_price,
    COUNT(*) AS number_of_transactions
FROM sale_prices
GROUP BY area_en
ORDER BY median_price_per_area DESC;
