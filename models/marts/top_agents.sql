SELECT a.first_name, a.last_name, a.specialization, ROUND(SUM(t.commission_earned)::numeric, 2) AS total_commission
FROM {{ ref('stg_agents') }} AS a
JOIN {{ ref('stg_transactions') }} AS t
	ON a.agent_id = t.agent_id
WHERE t.status = 'closed'
GROUP BY 1, 2, 3
ORDER BY 4 DESC
