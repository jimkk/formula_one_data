SELECT
    result_id,
    race_id,
    driver_id,
    constructor_id,
    "number" as results_number,
    grid,
    position,
    "positionText" as position_text,
    "positionOrder" as position_order,
    points,
    laps,
    "time" as results_time,
    "fastestLap" as fastest_lap,
    "fastestLapTime" as fastest_lap_time,
    "fastestLapSpeed" as fastest_lap_speed,
    rank,
    status_id
FROM
    {{ source('f1', 'results') }}