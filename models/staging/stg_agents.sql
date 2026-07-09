{{ config(materialized='view') }}

WITH source AS (
   SELECT agent_id,
      first_name,
      last_name,
      email,
      phone,
      license_number,
      specialization,
      city,
      hire_date,
      is_active
   FROM agents
)
SELECT * FROM source
