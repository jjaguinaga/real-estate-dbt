{{ config(materialized='view') }}

WITH source AS (
   SELECT property_id,
      address,
      city,
      zip_code,
      property_type,
      listing_type,
      sqft,
      price,
      year_built,
      agent_id,
      listed_date,
      is_available
   FROM properties
)
SELECT * FROM source 
