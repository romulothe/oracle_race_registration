-- Materialized view recommended by the SQL Access Advisor
CREATE MATERIALIZED VIEW mv_registrations_teresina
    REFRESH FORCE ON DEMAND
    ENABLE QUERY REWRITE
AS
SELECT
    cat.name AS category,

    COUNT(*) AS total_registrations

FROM
    registrations reg

INNER JOIN runners run ON reg.runner_id = run.runner_id

INNER JOIN categories cat ON reg.category_id = cat.category_id

WHERE
    reg.status = 'CONFIRMED'
    AND run.city = 'Teresina'

GROUP BY
    cat.name;

BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'RACE_APP', tabname => 'MV_REGISTRATIONS_TERESINA');
END;
/