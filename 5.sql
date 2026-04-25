DROP FUNCTION IF EXISTS GetYearDifference;

DELIMITER //

CREATE FUNCTION GetYearDifference(input_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(CONCAT(input_year, '-01-01'), '%Y-%m-%d'),
        CURDATE()
    );
END //

DELIMITER ;

SELECT
    id,
    year,
    STR_TO_DATE(CONCAT(year, '-01-01'), '%Y-%m-%d') AS first_day_of_year,
    CURDATE() AS current_date_value,
    GetYearDifference(year) AS year_difference
FROM infectious_cases_normalized;