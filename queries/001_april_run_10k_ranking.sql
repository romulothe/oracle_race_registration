-- ==================================================
-- April Run 2026 - 10K ranking
-- ==================================================
SELECT
    CASE
        WHEN res.status = 'FINISHED'
        THEN RANK() OVER (ORDER BY res.finish_seconds)
    END AS position,
    run.name,
    res.status,
    TO_CHAR(TRUNC(SYSDATE) + res.finish_seconds / 86400, 'HH24:MI:SS') AS finish_time
FROM
    results res
INNER JOIN registrations reg ON res.registration_id = reg.registration_id
INNER JOIN runners run ON reg.runner_id = run.runner_id
INNER JOIN routes rou ON reg.route_id = rou.route_id
WHERE 
    rou.code = 'AB26-10K'
ORDER BY
    res.finish_seconds NULLS LAST;