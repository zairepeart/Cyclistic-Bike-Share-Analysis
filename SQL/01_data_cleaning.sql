-- Cyclistic Bike Share Analysis
-- Author: Zaire Peart
-- Tool: Google BigQuery
-- Purpose: Data Cleaning and Validation

-- 1. Count original records and unique ride IDs

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT ride_id) AS unique_ride_ids
FROM
    `primal-abacus-512714-e8.cyclistic.trips_raw`;


-- 2. Identify duplicate ride IDs

SELECT
    ride_id,
    COUNT(*) AS duplicate_count
FROM
    `primal-abacus-512714-e8.cyclistic.trips_raw`
GROUP BY ride_id
HAVING COUNT(*) > 1;


-- 3. Remove duplicate records

CREATE TABLE
    `primal-abacus-512714-e8.cyclistic.trips_deduplicated` AS
SELECT * EXCEPT(row_num)
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY ride_id
            ORDER BY ride_id
        ) AS row_num
    FROM
        `primal-abacus-512714-e8.cyclistic.trips_raw`
    WHERE ride_id IS NOT NULL
)
WHERE row_num = 1;


-- 4. Validate missing values in essential fields

SELECT
    COUNTIF(started_at IS NULL) AS missing_start_times,
    COUNTIF(ended_at IS NULL) AS missing_end_times,
    COUNTIF(member_casual IS NULL) AS missing_rider_types
FROM
    `primal-abacus-512714-e8.cyclistic.trips_deduplicated`;


-- 5. Identify invalid and unusually long rides

SELECT
    COUNTIF(
        TIMESTAMP_DIFF(ended_at, started_at, SECOND) <= 0
    ) AS invalid_rides,
    COUNTIF(
        TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400
    ) AS rides_over_24_hours
FROM
    `primal-abacus-512714-e8.cyclistic.trips_deduplicated`;


-- 6. Calculate ride duration and create cleaned dataset

CREATE TABLE
    `primal-abacus-512714-e8.cyclistic.trips_cleaned` AS
SELECT
    *,
    TIMESTAMP_DIFF(
        ended_at, started_at, SECOND
    ) AS ride_length_seconds
FROM
    `primal-abacus-512714-e8.cyclistic.trips_deduplicated`
WHERE
    TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 0;


-- 7. Validate final cleaned dataset

SELECT
    COUNT(*) AS total_cleaned_rides,
    COUNTIF(ride_length_seconds <= 0) AS invalid_rides,
    COUNTIF(ride_length_seconds > 86400) AS rides_over_24_hours,
    COUNTIF(ride_length_seconds > 172800) AS rides_over_48_hours,
    COUNTIF(ride_length_seconds > 604800) AS rides_over_7_days
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`;


-- 8. Assess ride duration distribution

SELECT
    MIN(ride_length_seconds) AS shortest_ride_seconds,
    APPROX_QUANTILES(
        ride_length_seconds, 100
    )[OFFSET(50)] AS median_ride_seconds,
    MAX(ride_length_seconds) AS longest_ride_seconds
FROM
    `primal-abacus-512714-e8.cyclistic.trips_cleaned`;


-- Final Data Cleaning Results:
-- Original records: 6,115,982
-- Duplicate records removed: 35
-- Invalid duration records removed: 1,942
-- Final cleaned records: 6,114,005
-- Rides exceeding 24 hours retained: 5,302
-- Data retention: 99.97%
