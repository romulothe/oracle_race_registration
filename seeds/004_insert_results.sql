-- ==================================================
-- April Run 2026 results (time in seconds)
-- ==================================================
INSERT INTO results (registration_id, finish_seconds, status)
VALUES
    (
        (
            SELECT
                reg.registration_id
            FROM
                registrations reg
            INNER JOIN runners run ON reg.runner_id = run.runner_id
            INNER JOIN routes rou ON reg.route_id = rou.route_id
            WHERE
                run.email = 'ana.lima@example.com'
                AND rou.code = 'AB26-10K'
        ),
        3000, 'FINISHED'
    );

INSERT INTO results (registration_id, finish_seconds, status)
VALUES
    (
        (
            SELECT
                reg.registration_id
            FROM
                registrations reg
            INNER JOIN runners run ON reg.runner_id = run.runner_id
            INNER JOIN routes rou ON reg.route_id = rou.route_id
            WHERE
                run.email = 'bruno.carvalho@example.com'
                AND rou.code = 'AB26-10K'
        ),
        2700, 'FINISHED'
    );

INSERT INTO results (registration_id, finish_seconds, status)
VALUES
    (
        (
            SELECT
                reg.registration_id
            FROM
                registrations reg
            INNER JOIN runners run ON reg.runner_id = run.runner_id
            INNER JOIN routes rou ON reg.route_id = rou.route_id
            WHERE
                run.email = 'edmauuu@example.com'
                AND rou.code = 'AB26-10K'
        ),
        NULL, 'DNF'
    );

INSERT INTO results (registration_id, finish_seconds, status)
VALUES
    (
        (
            SELECT
                reg.registration_id
            FROM
                registrations reg
            INNER JOIN runners run ON reg.runner_id = run.runner_id
            INNER JOIN routes rou ON reg.route_id = rou.route_id
            WHERE
                run.email = 'carla.mendes@example.com'
                AND rou.code = 'AB26-5K'
        ),
        1750, 'FINISHED'
    );

INSERT INTO results (registration_id, finish_seconds, status)
VALUES
    (
        (
            SELECT
                reg.registration_id
            FROM
                registrations reg
            INNER JOIN runners run ON reg.runner_id = run.runner_id
            INNER JOIN routes rou ON reg.route_id = rou.route_id
            WHERE
                run.email = 'diego.sousa@example.com'
                AND rou.code = 'AB26-5K'
        ),
        NULL, 'DSQ'
    );

COMMIT;