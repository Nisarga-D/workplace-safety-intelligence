
BEGIN;

-- ==========================================
-- WORK HOURS RELATIONSHIPS
-- ==========================================

ALTER TABLE warehouse.fact_work_hours
ADD CONSTRAINT fk_hours_facility
FOREIGN KEY (facility_id)
REFERENCES warehouse.dim_facility(facility_id);

ALTER TABLE warehouse.fact_work_hours
ADD CONSTRAINT fk_hours_department
FOREIGN KEY (department_id)
REFERENCES warehouse.dim_department(department_id);

ALTER TABLE warehouse.fact_work_hours
ADD CONSTRAINT fk_hours_shift
FOREIGN KEY (shift_id)
REFERENCES warehouse.dim_shift(shift_id);


-- ==========================================
-- INCIDENT RELATIONSHIPS
-- ==========================================

ALTER TABLE warehouse.fact_incidents
ADD CONSTRAINT fk_incidents_facility
FOREIGN KEY (facility_id)
REFERENCES warehouse.dim_facility(facility_id);

ALTER TABLE warehouse.fact_incidents
ADD CONSTRAINT fk_incidents_department
FOREIGN KEY (department_id)
REFERENCES warehouse.dim_department(department_id);

ALTER TABLE warehouse.fact_incidents
ADD CONSTRAINT fk_incidents_shift
FOREIGN KEY (shift_id)
REFERENCES warehouse.dim_shift(shift_id);


-- ==========================================
-- TRAINING RELATIONSHIPS
-- ==========================================

ALTER TABLE warehouse.fact_training
ADD CONSTRAINT fk_training_facility
FOREIGN KEY (facility_id)
REFERENCES warehouse.dim_facility(facility_id);

ALTER TABLE warehouse.fact_training
ADD CONSTRAINT fk_training_department
FOREIGN KEY (department_id)
REFERENCES warehouse.dim_department(department_id);


-- ==========================================
-- INSPECTION RELATIONSHIPS
-- ==========================================

ALTER TABLE warehouse.fact_inspections
ADD CONSTRAINT fk_inspections_facility
FOREIGN KEY (facility_id)
REFERENCES warehouse.dim_facility(facility_id);

ALTER TABLE warehouse.fact_inspections
ADD CONSTRAINT fk_inspections_department
FOREIGN KEY (department_id)
REFERENCES warehouse.dim_department(department_id);


-- ==========================================
-- CORRECTIVE ACTION RELATIONSHIPS
-- ==========================================

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT fk_actions_facility
FOREIGN KEY (facility_id)
REFERENCES warehouse.dim_facility(facility_id);

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT fk_actions_department
FOREIGN KEY (department_id)
REFERENCES warehouse.dim_department(department_id);

ALTER TABLE warehouse.fact_corrective_actions
ADD CONSTRAINT fk_actions_inspection
FOREIGN KEY (inspection_id)
REFERENCES warehouse.fact_inspections(inspection_id);

COMMIT;
