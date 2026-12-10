-- Cyclistic Bike Share Analysis
-- Author: Zaire Peart
-- Tool: Google BigQuery
-- Purpose: Station Location Analysis


-- 1. Top 10 starting stations by rider type

WITH station_counts AS (
    SELECT
        member_casual,
        start_station_name,
        COUNT(*) AS total_rides
    FROM
        `primal-abacus-512714-e8.cyclistic.trips_cleaned`
    WHERE start_station_name IS NOT NULL
    GROUP BY member_casual, start_station_name
),

ranked_stations AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY member_casual
            ORDER BY total_rides DESC
        ) AS station_rank
    FROM station_counts
)

SELECT
    member_casual,
    station_rank,
    start_station_name,
    total_rides
FROM ranked_stations
WHERE station_rank <= 10
ORDER BY member_casual, station_rank;


-- 2. Top 10 ending stations by rider type

WITH station_counts AS (
    SELECT
        member_casual,
        end_station_name,
        COUNT(*) AS total_rides
    FROM
        `primal-abacus-512714-e8.cyclistic.trips_cleaned`
    WHERE end_station_name IS NOT NULL
    GROUP BY member_casual, end_station_name
),

ranked_stations AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY member_casual
            ORDER BY total_rides DESC
        ) AS station_rank
    FROM station_counts
)

SELECT
    member_casual,
    station_rank,
    end_station_name,
    total_rides
FROM ranked_stations
WHERE station_rank <= 10
ORDER BY member_casual, station_rank;


-- Key Findings:
-- Navy Pier was the most popular starting
-- and ending station among casual riders.
-- Casual starting rides at Navy Pier: 51,740
-- Casual ending rides at Navy Pier: 52,568
-- Top member starting station:
-- Canal St & Madison St (23,176 rides)
-- Top member ending station:
-- State St & Chicago Ave (22,654 rides)

-- Business Recommendation:
-- Test location-based membership promotions
-- at high-traffic stations frequently used
-- by casual riders.
