-- ==================================================
-- Events
-- ==================================================
INSERT INTO events (name, event_date, city, state, country, status)
VALUES
    ('April Run 2026', TO_DATE('2026-04-19', 'YYYY-MM-DD'), 'Teresina', 'PI', 'Brazil', 'CLOSED');

INSERT INTO events (name, event_date, city, state, country, status)
VALUES
    ('Cidade Verde Run 2027', TO_DATE('2027-03-14', 'YYYY-MM-DD'), 'Teresina', 'PI', 'Brazil', 'OPEN');
    
INSERT INTO events (name, event_date, city, state, country, status)
VALUES
    ('Sao Silvestre 2026', TO_DATE('2026-12-31', 'YYYY-MM-DD'), 'Sao Paulo', 'SP', 'Brazil', 'OPEN');

-- ==================================================
-- Routes
-- ==================================================
INSERT INTO routes (event_id, code, name, distance_km, slots, entry_fee, start_time)
VALUES
    (
        (SELECT event_id FROM events WHERE name = 'April Run 2026'),
        'AB26-5K', '5K', 5, 300, 60,
        TO_DATE('2026-04-19 06:00', 'YYYY-MM-DD HH24:MI')
    );

INSERT INTO routes (event_id, code, name, distance_km, slots, entry_fee, start_time)
VALUES
    (
        (SELECT event_id FROM events WHERE name = 'April Run 2026'),
        'AB26-10K', '10K', 10, 200, 80,
        TO_DATE('2026-04-19 06:00', 'YYYY-MM-DD HH24:MI')
    );

INSERT INTO routes (event_id, code, name, distance_km, slots, entry_fee, start_time)
VALUES
    (
        (SELECT event_id FROM events WHERE name = 'Cidade Verde Run 2027'),
        'CV27-21K', 'Half Marathon', 21.1, 150, 120,
        TO_DATE('2027-03-14 05:30', 'YYYY-MM-DD HH24:MI')
    );
    
INSERT INTO routes (event_id, code, name, distance_km, slots, entry_fee, start_time)
VALUES
    (
        (SELECT event_id FROM events WHERE name = 'Sao Silvestre 2026'),
        'SS26-15K', '15K', 15, 55000, 335.90,
        TO_DATE('2026-12-31 08:08', 'YYYY-MM-DD HH24:MI')
    );
    
COMMIT;