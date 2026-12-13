-- SQL Tuning Advisor on the demo query (large database)
DECLARE
    v_task_name VARCHAR2(100);
BEGIN
    v_task_name := DBMS_SQLTUNE.CREATE_TUNING_TASK(
        sql_text    => 'SELECT cat.name AS category, COUNT(*) AS total_registrations
                        FROM registrations reg
                        INNER JOIN runners run ON reg.runner_id = run.runner_id
                        INNER JOIN categories cat ON reg.category_id = cat.category_id
                        WHERE reg.status = ''CONFIRMED'' AND run.city = ''Teresina''
                        GROUP BY cat.name
                        ORDER BY total_registrations DESC',
        user_name   => 'RACE_APP',
        scope       => DBMS_SQLTUNE.SCOPE_COMPREHENSIVE,
        time_limit  => 120,
        task_name   => 'race_demo_tuning_large',
        description => 'Demo query tuning - large database'
    );

    DBMS_SQLTUNE.EXECUTE_TUNING_TASK(task_name => v_task_name);
END;
/

SET LONG 100000
SET LONGCHUNKSIZE 100000
SET PAGESIZE 0
SET LINESIZE 200

SELECT
    DBMS_SQLTUNE.REPORT_TUNING_TASK('race_demo_tuning_large')

FROM
    dual;

SET PAGESIZE 50