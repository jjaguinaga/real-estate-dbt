SELECT c.first_name, c.last_name, c.client_type, COUNT(t.status) AS total
FROM {{ ref('stg_clients') }} AS c
JOIN {{ ref('stg_transactions') }} AS t
	ON c.client_id = t.client_id
WHERE t.status = 'closed'
GROUP BY 1, 2, 3
HAVING COUNT(t.status) > 1
ORDER BY 4 DESC
