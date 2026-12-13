-- ==================================================
-- April Run 2026
-- ==================================================
INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'ana.lima@example.com'),
        (SELECT route_id FROM routes WHERE code = 'AB26-10K'),
        (SELECT category_id FROM categories WHERE name = 'F 30-39'),
        101, 'M', 'CONFIRMED', TO_DATE('2026-03-02', 'YYYY-MM-DD')
    );

INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'bruno.carvalho@example.com'),
        (SELECT route_id FROM routes WHERE code = 'AB26-10K'),
        (SELECT category_id FROM categories WHERE name = 'M 30-39'),
        102, 'G', 'CONFIRMED', TO_DATE('2026-03-05', 'YYYY-MM-DD')
    );

INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'edmauuu@example.com'),
        (SELECT route_id FROM routes WHERE code = 'AB26-10K'),
        (SELECT category_id FROM categories WHERE name = 'M 30-39'),
        103, 'L', 'CONFIRMED', TO_DATE('2026-03-08', 'YYYY-MM-DD')
    );

INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'carla.mendes@example.com'),
        (SELECT route_id FROM routes WHERE code = 'AB26-5K'),
        (SELECT category_id FROM categories WHERE name = 'F 40-49'),
        1, 'S', 'CONFIRMED', TO_DATE('2026-03-10', 'YYYY-MM-DD')
    );

INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'diego.sousa@example.com'),
        (SELECT route_id FROM routes WHERE code = 'AB26-5K'),
        (SELECT category_id FROM categories WHERE name = 'M 18-29'),
        2, 'M', 'CONFIRMED', TO_DATE('2026-03-12', 'YYYY-MM-DD')
    );

-- ==================================================
-- Sao Silvestre 2026
-- ==================================================
INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'edmauuu@example.com'),
        (SELECT route_id FROM routes WHERE code = 'SS26-15K'),
        (SELECT category_id FROM categories WHERE name = 'M 40-49'),
        1001, 'L', 'CONFIRMED', TO_DATE('2026-10-05', 'YYYY-MM-DD')
    );

INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'ana.lima@example.com'),
        (SELECT route_id FROM routes WHERE code = 'SS26-15K'),
        (SELECT category_id FROM categories WHERE name = 'F 30-39'),
        1002, 'M', 'CONFIRMED', TO_DATE('2026-10-06', 'YYYY-MM-DD')
    );

-- ==================================================
-- Cidade Verde Run 2027
-- ==================================================
INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'lucas.ferreira@example.com'),
        (SELECT route_id FROM routes WHERE code = 'CV27-21K'),
        (SELECT category_id FROM categories WHERE name = 'M 40-49'),
        1, 'XL', 'PENDING', TO_DATE('2026-12-01', 'YYYY-MM-DD')
    );

COMMIT;
