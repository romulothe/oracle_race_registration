-- ==================================================
-- Registrations per route
-- ==================================================
SELECT
    e.name AS event_name,
    rou.code,
    rou.slots,
    COUNT(reg.registration_id) AS total_registrations
FROM
    routes rou
INNER JOIN events e ON rou.event_id = e.event_id
LEFT JOIN registrations reg ON rou.route_id = reg.route_id
GROUP BY
    e.name,
    rou.code,
    rou.slots
ORDER BY
    e.name,
    rou.code;