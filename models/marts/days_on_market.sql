SELECT p.city, AVG(t.close_date - p.listed_date) AS days
FROM {{ ref('stg_properties') }} AS p
JOIN {{ ref('stg_transactions') }} AS t
	ON p.property_id = t.property_id
WHERE t.status = 'closed'
GROUP BY 1
