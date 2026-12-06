
BEGIN;

-- ==========================================
-- CREATE DATE DIMENSION
-- ==========================================

CREATE TABLE warehouse.dim_date (
    full_date DATE PRIMARY KEY,
    date_key INTEGER UNIQUE NOT NULL,
    year INTEGER NOT NULL,
    quarter INTEGER NOT NULL,
    quarter_name VARCHAR(5),
    month_number INTEGER NOT NULL,
    month_name VARCHAR(15),
    month_short VARCHAR(3),
    year_month VARCHAR(7),
    week_number INTEGER,
    iso_year INTEGER,
    day_of_month INTEGER,
    day_of_week INTEGER,
    day_name VARCHAR(15),
    is_weekend BOOLEAN,
    is_peak_season BOOLEAN
);


-- ==========================================
-- POPULATE DATE DIMENSION
-- ==========================================

INSERT INTO warehouse.dim_date

SELECT
    d::DATE AS full_date,

    TO_CHAR(d, 'YYYYMMDD')::INTEGER
        AS date_key,

    EXTRACT(YEAR FROM d)::INTEGER
        AS year,

    EXTRACT(QUARTER FROM d)::INTEGER
        AS quarter,

    'Q' || EXTRACT(QUARTER FROM d)::INTEGER
        AS quarter_name,

    EXTRACT(MONTH FROM d)::INTEGER
        AS month_number,

    TO_CHAR(d, 'FMMonth')
        AS month_name,

    TO_CHAR(d, 'Mon')
        AS month_short,

    TO_CHAR(d, 'YYYY-MM')
        AS year_month,

    EXTRACT(WEEK FROM d)::INTEGER
        AS week_number,

    EXTRACT(ISOYEAR FROM d)::INTEGER
        AS iso_year,

    EXTRACT(DAY FROM d)::INTEGER
        AS day_of_month,

    EXTRACT(ISODOW FROM d)::INTEGER
        AS day_of_week,

    TO_CHAR(d, 'FMDay')
        AS day_name,

    EXTRACT(ISODOW FROM d) IN (6, 7)
        AS is_weekend,

    EXTRACT(MONTH FROM d) IN (11, 12)
        AS is_peak_season

FROM generate_series(
    DATE '2024-01-01',
    DATE '2026-12-31',
    INTERVAL '1 day'
) AS calendar(d);


-- ==========================================
-- CONVERT FACT DATE COLUMNS TO DATE
-- ==========================================

ALTER TABLE warehouse.fact_work_hours
ALTER COLUMN work_date TYPE DATE;

ALTER TABLE warehouse.fact_incidents
ALTER COLUMN incident_date TYPE DATE;

ALTER TABLE warehouse.fact_training
ALTER COLUMN assigned_date TYPE DATE,
ALTER COLUMN completion_date TYPE DATE;

ALTER TABLE warehouse.fact_inspections
ALTER COLUMN inspection_date TYPE DATE;

ALTER TABLE warehouse.fact_corrective_actions
ALTER COLUMN created_date TYPE DATE,
ALTER COLUMN due_date TYPE DATE,
ALTER COLUMN closed_date TYPE DATE;


-- ==========================================
-- ESTABLISH DATE RELATIONSHIPS
-- ==========================================

ALTER TABLE warehouse.fact_work_hours
ADD CONSTRAINT fk_hours_date
FOREIGN KEY (work_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_incidents
ADD CONSTRAINT fk_incidents_date
FOREIGN KEY (incident_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_training
ADD CONSTRAINT fk_training_assigned_date
FOREIGN KEY (assigned_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_training
ADD CONSTRAINT fk_training_completion_date
FOREIGN KEY (completion_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_inspections
ADD CONSTRAINT fk_inspections_date
FOREIGN KEY (inspection_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT fk_actions_created_date
FOREIGN KEY (created_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT fk_actions_due_date
FOREIGN KEY (due_date)
REFERENCES warehouse.dim_date(full_date);

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT fk_actions_closed_date
FOREIGN KEY (closed_date)
REFERENCES warehouse.dim_date(full_date);

COMMIT;
