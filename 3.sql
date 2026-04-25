SELECT
    e.entity,
    e.code,
    AVG(icn.Number_rabies) AS avg_rabies,
    MIN(icn.Number_rabies) AS min_rabies,
    MAX(icn.Number_rabies) AS max_rabies,
    SUM(icn.Number_rabies) AS sum_rabies
FROM infectious_cases_normalized icn
JOIN entities e ON e.id = icn.entity_id
WHERE icn.Number_rabies IS NOT NULL
GROUP BY e.entity, e.code
ORDER BY avg_rabies DESC
LIMIT 10;