{{config(
    materialized='table'
)}}

SELECT
    position_change.driver_id,
    position_change.race_id,
    position_change.race_year,
    position_change.position_change
FROM
    {{ ref('int_driver_race_position_change_with_year') }} AS position_change
LEFT JOIN
    {{ ref('int_driver_race_position_change_with_year') }} AS highest_position_change
    ON position_change.driver_id = highest_position_change.driver_id
    AND position_change.race_year = highest_position_change.race_year
    AND position_change.position_change < highest_position_change.position_change
WHERE highest_position_change.race_id IS NULL