
BEGIN;

-- ==========================================
-- WORK HOURS INDEXES
-- ==========================================

CREATE INDEX IF NOT EXISTS idx_hours_facility_date
ON warehouse.fact_work_hours (
    facility_id, work_date
);

CREATE INDEX IF NOT EXISTS idx_hours_department_date
ON warehouse.fact_work_hours (
    department_id, work_date
);


-- ==========================================
-- INCIDENT INDEXES
-- ==========================================

CREATE INDEX IF NOT EXISTS idx_incidents_date
ON warehouse.fact_incidents (incident_date);

CREATE INDEX IF NOT EXISTS idx_incidents_facility_date
ON warehouse.fact_incidents (
    facility_id, incident_date
);

CREATE INDEX IF NOT EXISTS idx_incidents_department_date
ON warehouse.fact_incidents (
    department_id, incident_date
);

CREATE INDEX IF NOT EXISTS idx_incidents_recordable
ON warehouse.fact_incidents (incident_date)
WHERE recordable = 1;


-- ==========================================
-- TRAINING INDEXES
-- ==========================================

CREATE INDEX IF NOT EXISTS idx_training_facility_date
ON warehouse.fact_training (
    facility_id, assigned_date
);

CREATE INDEX IF NOT EXISTS idx_training_assigned_date
ON warehouse.fact_training (assigned_date);


-- ==========================================
-- INSPECTION INDEXES
-- ==========================================

CREATE INDEX IF NOT EXISTS idx_inspections_facility_date
ON warehouse.fact_inspections (
    facility_id, inspection_date
);

CREATE INDEX IF NOT EXISTS idx_inspections_date
ON warehouse.fact_inspections (inspection_date);


-- ==========================================
-- CORRECTIVE ACTION INDEXES
-- ==========================================

CREATE INDEX IF NOT EXISTS idx_actions_facility_date
ON warehouse.fact_corrective_actions (
    facility_id, created_date
);

CREATE INDEX IF NOT EXISTS idx_actions_due_date
ON warehouse.fact_corrective_actions (due_date);

CREATE INDEX IF NOT EXISTS idx_actions_inspection
ON warehouse.fact_corrective_actions (inspection_id);


-- ==========================================
-- UPDATE QUERY PLANNER STATISTICS
-- ==========================================

ANALYZE warehouse.fact_work_hours;
ANALYZE warehouse.fact_incidents;
ANALYZE warehouse.fact_training;
ANALYZE warehouse.fact_inspections;
ANALYZE warehouse.fact_corrective_actions;

COMMIT;
