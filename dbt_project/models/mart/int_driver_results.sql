SELECT
    drivers.driver_id,
    drivers.driver_ref,
    races.race_id,
    races.race_year,
    races.round,
    races.circuit_id,
    races.race_name,
    races.race_date,
    races.race_time,
    races.race_url,
    results.result_id,
    results.grid,
    results.position,
    results.points,
    results.laps,
    results.results_time
FROM
    {{ ref('stg_drivers') }} AS drivers
JOIN
    {{ ref('stg_results') }} AS results
    ON drivers.driver_id = results.driver_id
JOIN
    {{ ref('stg_races') }} AS races
    ON results.race_id = races.race_id