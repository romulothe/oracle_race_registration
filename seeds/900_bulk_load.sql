-- Run once. A second run fails on uk_runners_email (runner<N>@example.com already exists).

-- Bulk load, part 1: runners (200,000 rows)
INSERT INTO runners
    (name, email, birth_date, gender, city, state, country)

SELECT
    'Runner ' || LEVEL,

    'runner' || LEVEL || '@example.com',

    TRUNC(SYSDATE) - TRUNC(DBMS_RANDOM.VALUE(18 * 365, 70 * 365)),

    CASE MOD(LEVEL, 2) WHEN 0 THEN 'F' ELSE 'M' END,

    CASE
        WHEN MOD(LEVEL, 20) = 0 THEN 'Teresina'
        WHEN MOD(LEVEL, 4) = 1 THEN 'Timon'
        WHEN MOD(LEVEL, 4) = 2 THEN 'Picos'
        WHEN MOD(LEVEL, 4) = 3 THEN 'Fortaleza'
        ELSE 'Sao Paulo'
    END,

    CASE
        WHEN MOD(LEVEL, 20) = 0 THEN 'PI'
        WHEN MOD(LEVEL, 4) = 1 THEN 'MA'
        WHEN MOD(LEVEL, 4) = 2 THEN 'PI'
        WHEN MOD(LEVEL, 4) = 3 THEN 'CE'
        ELSE 'SP'
    END,

    'Brazil'

FROM
    dual

CONNECT BY LEVEL <= 200000;

COMMIT;

-- Bulk load, part 2: registrations (every new runner joins each route that has a matching age category)
-- Note: an earlier version filtered rows with DBMS_RANDOM.VALUE < 0.55, but Oracle evaluated it
-- once per query, so it never filtered (see docs/learning_log.md).
INSERT INTO registrations
    (runner_id, route_id, category_id, bib_number, shirt_size, status)

SELECT
    run.runner_id,

    rou.route_id,

    cat.category_id,

    10000 + run.runner_id,

    CASE MOD(run.runner_id, 6)
        WHEN 0 THEN 'XS'
        WHEN 1 THEN 'S'
        WHEN 2 THEN 'M'
        WHEN 3 THEN 'L'
        WHEN 4 THEN 'XL'
        ELSE 'XXL'
    END,

    CASE
        WHEN MOD(run.runner_id + rou.route_id, 10) <= 6 THEN 'CONFIRMED'
        WHEN MOD(run.runner_id + rou.route_id, 10) <= 8 THEN 'PENDING'
        ELSE 'CANCELLED'
    END

FROM
    runners run

CROSS JOIN routes rou

INNER JOIN events eve ON rou.event_id = eve.event_id

INNER JOIN categories cat
    ON  cat.gender = run.gender
    AND TRUNC(MONTHS_BETWEEN(eve.event_date, run.birth_date) / 12) >= cat.min_age
    AND (TRUNC(MONTHS_BETWEEN(eve.event_date, run.birth_date) / 12) <= cat.max_age
         OR cat.max_age IS NULL)

WHERE
    run.email LIKE 'runner%@example.com';

COMMIT;

-- ==========================================================================
-- Sanity check: expect 794,890 registrations in total (8 hand-made + 794,882 bulk).
SELECT
    status,

    COUNT(*) AS total

FROM
    registrations

GROUP BY
    status

ORDER BY
    total DESC;