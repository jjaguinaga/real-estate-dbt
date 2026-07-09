{{ config(materialized='view') }}

WITH source AS (
   SELECT transaction_id,
      property_id,
      agent_id,
      client_id,
      transaction_type,
      status,
      list_price,
      sale_price,
      commission_earned,
      close_date
   FROM transactions
)
SELECT * FROM source
