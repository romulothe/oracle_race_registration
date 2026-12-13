-- Dedicated tablespace for the race registration project
-- Run as SYSDBA. Adjust the datafile path to your environment.
CREATE SMALLFILE TABLESPACE ts_race
    DATAFILE 'C:\app\oracle\oradata\orcl1\TS_RACE01.DBF'
    SIZE 50M
    AUTOEXTEND ON NEXT 50M
    MAXSIZE 500M;