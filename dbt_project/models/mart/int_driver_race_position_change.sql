SELECT
    driver_id,
    race_id,
    position,
    grid,
    (grid - position::bigint) AS position_change
FROM
    {{ ref('int_driver_results') }}
WHERE position <> '\N'