-- ==================================================
-- Finisher statistics per route
-- ==================================================
SELECT
    rou.code,

    COUNT(*) AS finishers,

    MIN(res.finish_seconds) AS fastest_seconds,

    ROUND(AVG(res.finish_seconds)) AS average_seconds

FROM
    results res

INNER JOIN registrations reg ON res.registration_id = reg.registration_id

INNER JOIN routes rou ON reg.route_id = rou.route_id

WHERE
    res.status = 'FINISHED'

GROUP BY
    rou.code

HAVING
    COUNT(*) >= 2

ORDER BY
    rou.code;