-- ==================================================
-- Categories
-- ==================================================
INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('F 18-29', 'F', 18, 29);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('F 30-39', 'F', 30, 39);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('F 40-49', 'F', 40, 49);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('F 50+', 'F', 50, NULL);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('M 18-29', 'M', 18, 29);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('M 30-39', 'M', 30, 39);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('M 40-49', 'M', 40, 49);

INSERT INTO categories (name, gender, min_age, max_age)
VALUES
    ('M 50+', 'M', 50, NULL);

-- ==================================================
-- Runners (fictitious data)
-- ==================================================
INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Ana Beatriz Lima', 'ana.lima@example.com', TO_DATE('1994-03-12', 'YYYY-MM-DD'), 'F', 'Teresina', 'PI', 'Brazil');

INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Bruno Carvalho', 'bruno.carvalho@example.com', TO_DATE('1988-07-25', 'YYYY-MM-DD'), 'M', 'Teresina', 'PI', 'Brazil');

INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Carla Mendes', 'carla.mendes@example.com', TO_DATE('1979-11-02', 'YYYY-MM-DD'), 'F', 'Timon', 'MA', 'Brazil');

INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Diego Sousa', 'diego.sousa@example.com', TO_DATE('2001-01-30', 'YYYY-MM-DD'), 'M', 'Teresina', 'PI', 'Brazil');

INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Elisa Monteiro', 'elisa.monteiro@example.com', TO_DATE('1969-09-14', 'YYYY-MM-DD'), 'F', 'Teresina', 'PI', 'Brazil');

INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Lucas Ferreira', 'lucas.ferreira@example.com', TO_DATE('1983-04-03', 'YYYY-MM-DD'), 'M', 'Picos', 'PI', 'Brazil');

INSERT INTO runners (name, email, birth_date, gender, city, state, country)
VALUES
    ('Francisco Edimar Furtado Melo Filho', 'edmauuu@example.com', TO_DATE('1986-05-12', 'YYYY-MM-DD'), 'M', 'Teresina', 'PI', 'Brazil');
    
COMMIT;


