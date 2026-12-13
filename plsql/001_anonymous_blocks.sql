-- ==================================================
-- Insert a runner using variables and %TYPE
-- ==================================================
DECLARE
    v_name runners.name%TYPE := 'Helena Costa';
    v_email runners.email%TYPE := 'Helena.Costa@Example.com';
    v_birth_date runners.birth_date%TYPE := TO_DATE('1992-08-17', 'YYYY-MM-DD');
    v_gender runners.gender%TYPE := 'F';
    v_city runners.city%TYPE := 'Teresina';
    v_state runners.state%TYPE := 'PI';
    v_country runners.country%TYPE := 'Brazil';
BEGIN
    INSERT INTO runners (name, email, birth_date, gender, city, state, country)
    VALUES
        (v_name, LOWER(v_email), v_birth_date, v_gender, v_city, v_state, v_country);
        
    COMMIT;
END;
/

SELECT
    runner_id,

    name,

    email

FROM
    runners

WHERE
    email = 'helena.costa@example.com';