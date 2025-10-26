SELECT
    drivers.driver_id,
    points_by_year.race_year AS best_year,
    points_by_year.points AS points
FROM
    {{ ref('stg_drivers') }} drivers
JOIN
    {{ ref('int_points_by_year') }} points_by_year
    ON drivers.driver_id = points_by_year.driver_id
LEFT JOIN
    {{ ref('int_points_by_year')}} highest_points
    ON points_by_year.driver_id = highest_points.driver_id
    AND points_by_year.points < highest_points.points
WHERE highest_points.driver_id IS NULL
