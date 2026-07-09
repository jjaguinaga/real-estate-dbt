SELECT status, SUM(commission_earned) AS total_earned
FROM {{ ref('stg_transactions') }}
WHERE status = 'closed'
GROUP BY 1
