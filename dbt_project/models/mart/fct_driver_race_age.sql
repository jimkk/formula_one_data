{{config(
    materialized='incremental',
    description='The age of each driver in each race'
)}}

SELECT
    driver_results.driver_id,
    driver_results.race_id,
    driver_results.race_date,
    EXTRACT(YEAR FROM AGE(driver_results.race_date, drivers.dob)) AS driver_age
FROM
    {{ ref('int_driver_results') }} driver_results
JOIN
    {{ ref('stg_drivers') }} drivers
    ON driver_results.driver_id = drivers.driver_id
{% if is_incremental() %}
WHERE driver_results.race_date > ( 
    SELECT
        race_date
    FROM
        {{ this }}
    ORDER BY race_date DESC
    LIMIT 1
    )
{% endif %}
