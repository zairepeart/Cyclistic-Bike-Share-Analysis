# Cyclistic Bike Share Analysis

Google Data Analytics Professional Certificate - Capstone Project

**Author:** Zaire Peart

## Project Overview

This end-to-end data analytics case study examines 12 months of Chicago bike-share trip data to identify differences in riding behavior between casual riders and annual members.

The primary business objective is to develop data-driven marketing recommendations that encourage casual riders to convert into annual members.

## Tools and Technologies

- SQL
- Google BigQuery
- Tableau Public
- Google Docs

## Dataset

- Source: Divvy Bike Share Trip Data
- Date range: September 2025 - August 2026
- Original records: 6,115,982
- Cleaned records: 6,114,005
- Data retention: 99.97%

[Original Data Source](https://divvy-tripdata.s3.amazonaws.com/index.html)

## Data Cleaning and Processing

- Imported 12 monthly CSV files into Google BigQuery.
- Identified and removed 35 duplicate records.
- Validated missing values in essential data fields.
- Calculated ride duration using SQL.
- Removed 1,942 rides with invalid durations.
- Assessed unusually long rides and potential outliers.
- Created a cleaned dataset for analysis and visualization.

## Key Findings

- Annual members accounted for 64.7% of total rides, compared to 35.3% for casual riders.
- Casual rides averaged 20.70 minutes, compared to 12.36 minutes for annual member rides.
- Casual rides were approximately 67.5% longer on average.
- Approximately 37.3% of casual rides occurred on weekends, compared to 23.3% of annual member rides.
- Casual ride activity peaked in July with 357,632 rides.
- Electric bikes accounted for 73.59% of casual rides and 68.05% of annual member rides.
- Navy Pier was the most popular starting and ending station among casual riders.

## Data Visualizations

Two interactive dashboards were developed using Tableau Public to communicate key findings and support data-driven business recommendations.

- [Rider Behavior Analysis](https://public.tableau.com/views/CYCLISTICBIKESHAREANALYSIS_17948827637100/RiderBehaviorAnalysis)
- [Station Location Analysis](https://public.tableau.com/views/CYCLISTICBIKESHAREANALYSIS_17948827637100/StationLocationAnalysis)

## Business Recommendations

1. Launch targeted seasonal and weekend membership marketing campaigns.
2. Implement location-based membership promotions at high-traffic stations.
3. Test electric bike membership incentives to encourage casual riders to become annual members.

Campaign effectiveness should be evaluated through membership conversion rates, promotional offer redemptions, customer acquisition costs, retention rates, and revenue.

## Data Limitations

The dataset does not contain individual customer identities, demographic information, or purchase histories. Findings reflect trip-level behavior rather than individual customer behavior. Marketing recommendations should be tested before implementation.

## Skills Demonstrated

- Data cleaning and validation
- SQL querying
- Data aggregation
- Exploratory data analysis
- Data visualization
- Dashboard development
- Business problem-solving
- Data storytelling
- Strategic recommendations

## Conclusion

This project demonstrates how SQL, Google BigQuery, and Tableau Public can be used to transform millions of raw data records into actionable business insights that support strategic decision-making.
