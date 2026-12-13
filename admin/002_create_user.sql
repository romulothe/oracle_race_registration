-- Application user (schema owner)
-- The password is requested at run time and is never stored in the repository.
CREATE USER race_app IDENTIFIED BY "&app_password"
    DEFAULT TABLESPACE ts_race
    QUOTA UNLIMITED ON ts_race;