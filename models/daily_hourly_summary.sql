-- Mart model: trip stats grouped by pickup hour
SELECT
    pickup_hour,
    COUNT(*)                         AS total_trips,
    ROUND(AVG(fare_amount), 2)       AS avg_fare,
    ROUND(AVG(duration_min), 2)      AS avg_duration_min,
    ROUND(AVG(trip_distance), 2)     AS avg_distance
FROM {{ ref('stg_taxi_trips') }}
GROUP BY pickup_hour
ORDER BY pickup_hour
