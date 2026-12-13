-- ==================================================
-- Race events
-- ==================================================
CREATE TABLE events(
    event_id   NUMBER GENERATED ALWAYS AS IDENTITY,
    name       VARCHAR2(100)  NOT NULL,
    event_date DATE           NOT NULL,
    city       VARCHAR2(50)   NOT NULL,
    state      VARCHAR2(3)    NOT NULL,
    country    VARCHAR2(100)  NOT NULL,
    status     VARCHAR2(10)   NOT NULL
);

ALTER TABLE events
    ADD CONSTRAINT pk_events PRIMARY KEY (event_id);
    
-- ==================================================
-- Routes offered by each event
-- ==================================================
CREATE TABLE routes (
    route_id    NUMBER GENERATED ALWAYS AS IDENTITY,
    event_id    NUMBER          NOT NULL,
    code        VARCHAR2(10)    NOT NULL,
    name        VARCHAR2(50)    NOT NULL,
    distance_km NUMBER(10, 2)   NOT NULL,
    slots       NUMBER(5)       NOT NULL,
    entry_fee   NUMBER(10, 2)   NOT NULL,
    start_time  DATE            NOT NULL
);

ALTER TABLE routes
    ADD CONSTRAINT pk_routes PRIMARY KEY (route_id);
    
ALTER TABLE routes
    ADD CONSTRAINT fk_routes_events
        FOREIGN KEY (event_id)
        REFERENCES events (event_id);
    
-- ==================================================
-- Runners
-- ==================================================
CREATE TABLE runners (
    runner_id  NUMBER GENERATED ALWAYS AS IDENTITY,
    name            VARCHAR2(100)    NOT NULL,
    email           VARCHAR2(100)    NOT NULL,
    birth_date      DATE             NOT NULL,
    gender          CHAR(1)          NOT NULL,
    city            VARCHAR2(50)     NOT NULL,
    state           VARCHAR2(3)      NOT NULL,
    country         VARCHAR2(100)    NOT NULL
);

ALTER TABLE runners
    ADD CONSTRAINT pk_runners PRIMARY KEY (runner_id);

-- ==================================================
-- Age and gender categories
-- ==================================================
CREATE TABLE categories (
    category_id    NUMBER GENERATED ALWAYS AS IDENTITY,
    name           VARCHAR2(20)    NOT NULL,
    gender         CHAR(1)         NOT NULL,
    min_age        NUMBER(3)       NOT NULL,
    max_age        NUMBER(3)
);

ALTER TABLE categories
    ADD CONSTRAINT pk_categories PRIMARY KEY (category_id);

-- ==================================================
-- Race registrations
-- ==================================================
CREATE TABLE registrations (
    registration_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    runner_id           NUMBER          NOT NULL,
    route_id            NUMBER          NOT NULL,
    category_id         NUMBER          NOT NULL,
    bib_number          NUMBER(6)       NOT NULL,
    shirt_size          VARCHAR2(3)     NOT NULL,
    status              VARCHAR2(10)    NOT NULL,
    registration_date   DATE            DEFAULT SYSDATE NOT NULL
);

ALTER TABLE registrations
    ADD CONSTRAINT pk_registrations PRIMARY KEY (registration_id);

ALTER TABLE registrations
    ADD CONSTRAINT fk_registrations_runners
        FOREIGN KEY (runner_id)
        REFERENCES runners (runner_id);
        
ALTER TABLE registrations
    ADD CONSTRAINT fk_registrations_routes
        FOREIGN KEY (route_id)
        REFERENCES routes (route_id);
        
ALTER TABLE registrations
    ADD CONSTRAINT fk_registrations_categories
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id);
        
-- ==================================================
-- Race results
-- ==================================================
CREATE TABLE results (
    result_id          NUMBER GENERATED ALWAYS AS IDENTITY,
    registration_id    NUMBER          NOT NULL,
    finish_seconds     NUMBER(6),
    status             VARCHAR2(10)    NOT NULL
);

ALTER TABLE results
    ADD CONSTRAINT pk_results PRIMARY KEY (result_id);

ALTER TABLE results
    ADD CONSTRAINT fk_results_registrations
        FOREIGN KEY (registration_id)
        REFERENCES registrations (registration_id);

ALTER TABLE results
    ADD CONSTRAINT uk_results_registration UNIQUE (registration_id);
        




















