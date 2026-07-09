SELECT listing_type, COUNT(listing_type) AS total_count
FROM {{ ref('stg_properties') }}
GROUP BY 1
