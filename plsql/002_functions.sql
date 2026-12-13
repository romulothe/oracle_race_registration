-- ==================================================
-- Runner age on a given date (default: today)
-- ==================================================
CREATE OR REPLACE FUNCTION get_runner_age (
    p_runner_id      IN runners.runner_id%TYPE,
    p_reference_date IN DATE DEFAULT sysdate)
RETURN 
    NUMBER 
IS
    v_birth_date runners.birth_date%TYPE;
BEGIN
    SELECT
        birth_date
    INTO v_birth_date
    FROM
        runners
    WHERE
        runner_id = p_runner_id;

    RETURN 
        TRUNC(months_between(p_reference_date, v_birth_date) / 12);
END;
/

-- ==================================================
SET SERVEROUTPUT ON;

DECLARE
    v_runner_id runners.runner_id%TYPE;
    v_age       NUMBER;
BEGIN
    SELECT
        runner_id
    INTO v_runner_id
    FROM 
        runners
    WHERE
        email = 'ana.lima@example.com';
    
    v_age := get_runner_age(v_runner_id);
    dbms_output.put_line('Ana age today: ' || v_age);
END;
/

-- ==================================================
SELECT
    name,
    get_runner_age(runner_id) AS age_today,
    get_runner_age(runner_id, TO_DATE('2026-04-19', 'YYYY-MM-DD')) AS age_on_april_run
FROM
    runners
ORDER BY
    name;
    
COMMIT;
    