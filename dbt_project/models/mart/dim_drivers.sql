{{config(
    materialized='table'
)}}

SELECT
    drivers.*,
    best_year.best_year,
    best_year.points
FROM
    {{ ref('stg_drivers') }} drivers
LEFT JOIN
    {{ ref('int_best_year_by_driver') }} best_year
ON drivers.driver_id = best_year.driver_id