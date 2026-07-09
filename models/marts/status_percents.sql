SELECT status, ROUND(COUNT(status) * 100.0 / SUM(COUNT(status)) OVER (), 2) AS percent
FROM {{ ref('stg_transactions') }}
GROUP BY 1
