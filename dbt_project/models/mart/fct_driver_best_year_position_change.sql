{{config(
    materialized='table'
)}}

SELECT
    by_year.driver_id,
    string_agg(by_year.race_year::text, ','),
    by_year.position_change
FROM
    {{ ref('fct_driver_race_position_change_best_of_years') }} by_year
LEFT JOIN
    {{ ref('fct_driver_race_position_change_best_of_years') }} best_year
    ON by_year.driver_id = best_year.driver_id
    AND by_year.position_change < best_year.position_change
WHERE best_year.driver_id IS NULL

GROUP BY by_year.driver_id, by_year.position_change
