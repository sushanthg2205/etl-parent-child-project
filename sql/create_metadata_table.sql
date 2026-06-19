CREATE TABLE etl_metadata (
    id SERIAL PRIMARY KEY,
    last_loaded_date DATE
);

INSERT INTO etl_metadata(last_loaded_date)
VALUES ('2024-01-01');