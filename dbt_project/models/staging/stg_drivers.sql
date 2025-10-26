SELECT
    driver_id,
    "driverRef" as driver_ref,
    "number" as driver_number,
    code,
    forename,
    surname,
    dob,
    nationality,
    "url" as driver_url
FROM
    {{ source('f1', 'drivers') }}