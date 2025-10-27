SELECT 
    race_id,
    "year" as race_year,
    round,
    circuit_id,
    "name" as race_name,
    "date"::date as race_date,
    "time" as race_time,
    "url" as race_url
FROM
    {{ source('f1', 'races') }}