{{ config(materialized='view') }}

WITH source AS (
   SELECT client_id,
      first_name,
      last_name,
      email,
      phone,
      client_type,
      preferred_city,
      budget,
      signup_date,
      is_active
   FROM clients 
)
SELECT * FROM source
