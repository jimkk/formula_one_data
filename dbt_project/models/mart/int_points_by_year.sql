SELECT
    results.driver_id,
    races.race_year,
    SUM(results.points) AS points
FROM
    {{ ref('stg_results') }} results
JOIN
    {{ ref('stg_races') }} races
    ON results.race_id = races.race_id
GROUP BY results.driver_id, races.race_year