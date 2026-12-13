SELECT
    cat.name AS category,

    COUNT(*) AS total_registrations

FROM
    registrations reg

INNER JOIN runners run ON reg.runner_id = run.runner_id

INNER JOIN categories cat ON reg.category_id = cat.category_id

WHERE
    reg.status = 'CONFIRMED'
    AND run.city = 'Teresina'

GROUP BY
    cat.name

ORDER BY
    total_registrations DESC;
    
