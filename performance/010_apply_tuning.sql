-- Indexes recommended by the SQL Tuning Advisor for the demo query
CREATE INDEX idx_registrations_status_cat_runner
    ON registrations (status, category_id, runner_id);

CREATE INDEX idx_runners_city_runner
    ON runners (city, runner_id);
    
SELECT
    index_name,

    table_name

FROM
    user_indexes

WHERE
    index_name LIKE 'IDX_%';