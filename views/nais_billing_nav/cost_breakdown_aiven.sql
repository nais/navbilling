SELECT
    CAST(CONCAT(date, '-01') AS DATE) AS month,
    CASE
        WHEN SUBSTR(date, 6, 2) IN ('11', '12') THEN CAST(
            CAST(SUBSTR(date, 1, 4) AS INTEGER) + 1 AS STRING
        )
        ELSE SUBSTR(date, 1, 4)
    END AS billing_year,
    'aiven' AS project_name,
    environment AS env,
    team,
    tenant,
    CASE
        WHEN team = 'nais' THEN 'Plattform'
        ELSE 'Produktteam'
    END AS cost_category,
    service AS service_description,
    SUM(CAST(cost AS NUMERIC)) AS calculated_cost,
    status
FROM
    `nais-analyse-prod-2dcc.nais_billing_nav.aiven_cost_items`
WHERE
    tenant IN ('nav', 'dev-nais')
GROUP BY
    month,
    team,
    env,
    billing_year,
    service,
    tenant,
    status
