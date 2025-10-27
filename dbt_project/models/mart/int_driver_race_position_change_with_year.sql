SELECT
    driver_id,
    position_change.race_id,
    race_year,
    position_change
FROM 
    {{ ref('int_driver_race_position_change') }} position_change
JOIN 
    {{ ref('stg_races') }} races
    ON position_change.race_id = races.race_id