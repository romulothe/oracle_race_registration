-- ==================================================
-- Runners without any registration
-- ==================================================
SELECT
    run.name,

    run.email,

    run.city

FROM
    runners run

LEFT JOIN registrations reg ON run.runner_id = reg.runner_id

WHERE
    reg.registration_id IS NULL

ORDER BY
    run.name;