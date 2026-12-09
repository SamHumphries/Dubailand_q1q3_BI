-- Annual rent in AED per square metre for single-property registrations.
CREATE OR REPLACE VIEW dld.rent_per_m2_by_area AS
WITH rental_rates AS (
    SELECT
        UPPER(TRIM(area_en)) AS area_en,
        annual_amount / actual_area AS rent_per_m2
    FROM dld.rents
    WHERE trim(prop_sub_type_en) IN (
        'Arabian House', 'Complex Villas', 'Flat', 'Staff Accommodation',
        'Studio', 'Villa', 'Villa addendum'
    )
      AND actual_area > 1
      AND total_properties = 1
)
SELECT
    area_en,
    ROUND(MIN(rent_per_m2), 2) AS min_rent_per_m2,
    ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY rent_per_m2))::numeric, 2) AS median_rent_per_m2,
    ROUND(AVG(rent_per_m2), 2) AS avg_rent_per_m2,
    ROUND(MAX(rent_per_m2), 2) AS max_rent_per_m2,
    COUNT(*) AS rental_registrations
FROM rental_rates
GROUP BY area_en
HAVING COUNT(*) > 10;
