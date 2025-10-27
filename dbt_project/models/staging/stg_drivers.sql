SELECT
    driver_id,
    "driverRef" as driver_ref,
    "number" as driver_number,
    code,
    forename,
    surname,
    dob::date,
    nationality,
    "url" as driver_url
FROM
    {{ source('f1', 'drivers') }}