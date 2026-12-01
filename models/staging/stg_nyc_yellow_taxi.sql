{{ config(materialized='view') }}

-- ==============================================================================
-- STAGING MODEL: stg_nyc_yellow_taxi
-- Vrstva: Staging (Yellow Taxi Data)
-- ==============================================================================

WITH source_data AS (
    SELECT * FROM {{ source('raw', 'nyc_yellow_taxi') }}
)

SELECT 
VendorID AS vendor_id,
    tpep_pickup_datetime AS pickup_datetime,
    tpep_dropoff_datetime AS dropoff_datetime,
    passenger_count,
    trip_distance,
    RatecodeID AS rate_code_id,
    store_and_fwd_flag AS store_and_forward_flag,
    PULocationID AS pickup_location_id,
    DOLocationID AS dropoff_location_id,
    payment_type,
    fare_amount,
    extra,
    mta_tax AS mta_tax,
    tip_amount,
    tolls_amount,
    improvement_surcharge AS improvement_surcharge,
    total_amount
FROM source_data