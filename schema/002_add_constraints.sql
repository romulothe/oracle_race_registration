-- ==================================================
-- Events and routes
-- ==================================================
ALTER TABLE events
    ADD CONSTRAINT ck_events_status
        CHECK (status IN ('OPEN', 'CLOSED', 'CANCELLED'));

ALTER TABLE routes
    ADD CONSTRAINT uk_routes_code UNIQUE (code);

ALTER TABLE routes
    ADD CONSTRAINT ck_routes_values
        CHECK (distance_km > 0 AND slots > 0 AND entry_fee >= 0);

-- ==================================================
-- Runners and categories
-- ==================================================
ALTER TABLE runners
    ADD CONSTRAINT uk_runners_email UNIQUE (email);

ALTER TABLE runners
    ADD CONSTRAINT ck_runners_gender
        CHECK (gender IN ('F', 'M'));

ALTER TABLE categories
    ADD CONSTRAINT uk_categories_name UNIQUE (name);

ALTER TABLE categories
    ADD CONSTRAINT ck_categories_gender
        CHECK (gender IN ('F', 'M'));

ALTER TABLE categories
    ADD CONSTRAINT ck_categories_ages
        CHECK (min_age >= 0 AND (max_age IS NULL OR max_age >= min_age));

-- ==================================================
-- Registrations
-- ==================================================
ALTER TABLE registrations
    ADD CONSTRAINT uk_registrations_runner UNIQUE (runner_id, route_id);

ALTER TABLE registrations
    ADD CONSTRAINT uk_registrations_bib UNIQUE (route_id, bib_number);

ALTER TABLE registrations
    ADD CONSTRAINT ck_registrations_status
        CHECK (status IN ('PENDING', 'CONFIRMED', 'CANCELLED'));

ALTER TABLE registrations
    ADD CONSTRAINT ck_registrations_shirt
        CHECK (shirt_size IN ('XS', 'S', 'M', 'L', 'XL', 'XXL'));

-- ==================================================
-- Results
-- ==================================================
ALTER TABLE results
    ADD CONSTRAINT ck_results_status
        CHECK (status IN ('FINISHED', 'DNF', 'DSQ'));

ALTER TABLE results
    ADD CONSTRAINT ck_results_time
        CHECK (
            status <> 'FINISHED'
            OR (finish_seconds IS NOT NULL AND finish_seconds > 0)
        );
        
-- Test
INSERT INTO events (name, event_date, city, state, country, status)
VALUES  
    ('Test Event', TO_DATE('2026-12-20', 'YYYY-MM-DD'), 'Teresina', 'PI', 'Brazil', 'ABERTO');    
    
INSERT INTO registrations (runner_id, route_id, category_id, bib_number, shirt_size, status, registration_date)
VALUES
    (
        (SELECT runner_id FROM runners WHERE email = 'bruno.carvalho@example.com'),
        (SELECT route_id FROM routes WHERE code = 'AB26-10K'),
        (SELECT category_id FROM categories WHERE name = 'M 30-39'),
        102, 'L', 'CONFIRMED', TO_DATE('2026-03-05', 'YYYY-MM-DD')
    );

COMMIT;
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    