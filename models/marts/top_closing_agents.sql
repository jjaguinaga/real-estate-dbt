SELECT a.first_name, a.last_name, COUNT(t.status) AS total_closed
FROM {{ ref('stg_agents') }} AS a
JOIN {{ ref('stg_transactions') }} AS t
	ON a.agent_id = t.agent_id
WHERE t.status = 'closed'
GROUP BY 1, 2
ORDER BY 3 DESC
LIMIT 5
