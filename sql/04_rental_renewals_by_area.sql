CREATE OR REPLACE VIEW dld.rental_renewals_by_area AS
SELECT
    UPPER(TRIM(area_en)) AS area_en,
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE version_en = 'Renewed') AS total_renewed,
    COUNT(*) FILTER (WHERE version_en = 'New') AS total_new,
    ROUND(COUNT(*) FILTER (WHERE version_en = 'Renewed') / COUNT(*)::numeric, 3) AS renewed_pct,
    ROUND(COUNT(*) FILTER (WHERE version_en = 'New') / COUNT(*)::numeric, 3) AS new_pct
FROM dld.rents
WHERE TRIM(prop_sub_type_en) IN (
    'Arabian House', 'Complex Villas', 'Flat', 'Staff Accommodation',
    'Studio', 'Villa', 'Villa addendum'
)
GROUP BY UPPER(TRIM(area_en))
HAVING COUNT(*) > 10
ORDER BY renewed_pct DESC, total DESC;
