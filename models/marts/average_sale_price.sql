SELECT p.property_type, ROUND(AVG(t.sale_price)::numeric, 2) AS avg_sale_price
FROM {{ ref('stg_properties') }} AS p
JOIN {{ ref('stg_transactions') }} AS t
	ON p.property_id = t.property_id
WHERE t.status = 'closed'
GROUP BY 1
