-- Cyclistic Bike Share Analysis
-- Author: Zaire Peart
-- Tool: Google BigQuery
-- Purpose: Exploratory Data Analysis


-- 1. Total rides and percentage by rider type

SELECT
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_rides
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`
GROUP BY member_casual
ORDER BY total_rides DESC;


-- 2. Average and median ride duration

SELECT
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(
        AVG(ride_length_seconds) / 60, 2
    ) AS average_ride_minutes,
    ROUND(
        APPROX_QUANTILES(
            ride_length_seconds, 100
        )[OFFSET(50)] / 60, 2
    ) AS median_ride_minutes
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`
GROUP BY member_casual
ORDER BY average_ride_minutes DESC;


-- 3. Weekly riding patterns

SELECT
    member_casual,
    EXTRACT(DAYOFWEEK FROM started_at) AS day_number,
    FORMAT_DATE(
        '%A', DATE(started_at)
    ) AS day_of_week,
    COUNT(*) AS total_rides,
    ROUND(
        AVG(ride_length_seconds) / 60, 2
    ) AS average_ride_minutes
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`
GROUP BY member_casual, day_number, day_of_week
ORDER BY member_casual, day_number;


-- 4. Monthly and seasonal riding trends

SELECT
    member_casual,
    EXTRACT(MONTH FROM started_at) AS month_number,
    FORMAT_DATE(
        '%B', DATE(started_at)
    ) AS month_name,
    COUNT(*) AS total_rides,
    ROUND(
        AVG(ride_length_seconds) / 60, 2
    ) AS average_ride_minutes
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`
GROUP BY member_casual, month_number, month_name
ORDER BY member_casual, month_number;


-- 5. Bike type usage by rider type

SELECT
    member_casual,
    rideable_type,
    COUNT(*) AS total_rides,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY member_casual
        ), 2
    ) AS percentage_of_rides
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`
GROUP BY member_casual, rideable_type
ORDER BY member_casual, total_rides DESC;


-- Key Findings:
-- Total cleaned rides: 6,114,005
-- Annual member rides: 3,954,443 (64.7%)
-- Casual rides: 2,159,562 (35.3%)
-- Casual average ride duration: 20.70 minutes
-- Member average ride duration: 12.36 minutes
-- Casual rides peaked in July
-- Member rides peaked in August
-- Electric bikes were the most used bike type
-- among both rider groups.
