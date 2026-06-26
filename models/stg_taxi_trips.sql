-- Staging model: select and rename relevant fields from raw taxi data
SELECT
    VENDORID              AS vendor_id,
    TPEP_PICKUP_DATETIME  AS pickup_at,
    TPEP_DROPOFF_DATETIME AS dropoff_at,
    PASSENGER_COUNT       AS passenger_count,
    TRIP_DISTANCE         AS trip_distance,
    FARE_AMOUNT           AS fare_amount,
    DURATION_MIN          AS duration_min,
    FARE_PER_MILE         AS fare_per_mile,
    PICKUP_HOUR           AS pickup_hour
FROM {{ source('raw', 'taxi_trips') }}
