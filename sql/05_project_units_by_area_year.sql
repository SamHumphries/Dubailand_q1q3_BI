-- Completion year is based on the scheduled project end date.
CREATE OR REPLACE VIEW dld.project_units_by_area_year AS
SELECT
    UPPER(TRIM(area_en)) AS area_en,
    EXTRACT(YEAR FROM end_date) AS completion_year,
    SUM(cnt_unit) + SUM(cnt_villa) AS number_of_units
FROM dld.projects
WHERE cnt_villa > 1 OR cnt_unit > 1
GROUP BY UPPER(TRIM(area_en)), completion_year;
