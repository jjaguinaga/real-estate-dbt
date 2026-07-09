SELECT city, COUNT(city) AS total_listings
FROM {{ ref('stg_properties') }}
WHERE is_available = TRUE
GROUP BY 1
ORDER BY 2 DESC
