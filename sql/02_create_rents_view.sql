CREATE OR REPLACE VIEW dld.rents AS (
    SELECT *
    FROM dld.rents_q1
    UNION ALL
    SELECT *
    FROM dld.rents_q2
    UNION ALL
    SELECT *
    FROM dld.rents_q3
);
