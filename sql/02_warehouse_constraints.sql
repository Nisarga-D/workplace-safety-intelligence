
BEGIN;

-- Dimension table primary keys

ALTER TABLE warehouse.dim_facility
ADD CONSTRAINT pk_facility
PRIMARY KEY (facility_id);

ALTER TABLE warehouse.dim_department
ADD CONSTRAINT pk_department
PRIMARY KEY (department_id);

ALTER TABLE warehouse.dim_shift
ADD CONSTRAINT pk_shift
PRIMARY KEY (shift_id);


-- Fact table primary keys

ALTER TABLE warehouse.fact_work_hours
ADD CONSTRAINT pk_work_hours
PRIMARY KEY (
    work_date,
    facility_id,
    department_id,
    shift_id
);

ALTER TABLE warehouse.fact_incidents
ADD CONSTRAINT pk_incidents
PRIMARY KEY (incident_id);

ALTER TABLE warehouse.fact_training
ADD CONSTRAINT pk_training
PRIMARY KEY (training_id);

ALTER TABLE warehouse.fact_inspections
ADD CONSTRAINT pk_inspections
PRIMARY KEY (inspection_id);

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT pk_corrective_actions
PRIMARY KEY (action_id);

COMMIT;
