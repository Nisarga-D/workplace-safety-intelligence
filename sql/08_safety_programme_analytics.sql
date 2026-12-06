
BEGIN;

-- ==========================================
-- 1. REPORTING CUTOFF
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_reporting_period
AS

SELECT
    MIN(work_date) AS reporting_start,
    MAX(work_date) AS reporting_end
FROM warehouse.fact_work_hours;


-- ==========================================
-- 2. TRAINING STATUS AS OF REPORTING DATE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_training_detail
AS

SELECT
    t.*,

    t.assigned_date + 30 AS due_date,

    CASE
        WHEN t.completion_date <= p.reporting_end
            THEN 'Completed'

        WHEN t.assigned_date + 30 < p.reporting_end
            THEN 'Overdue'

        ELSE 'Pending'
    END AS reporting_status

FROM warehouse.fact_training t

CROSS JOIN analytics.vw_reporting_period p

WHERE t.assigned_date <= p.reporting_end;


-- ==========================================
-- 3. TRAINING COMPLIANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_training_compliance
AS

SELECT
    DATE_TRUNC('month', t.assigned_date)::DATE
        AS reporting_month,

    t.facility_id,
    f.country,
    f.city,

    t.department_id,
    d.department_name,

    COUNT(*) AS assigned_training,

    COUNT(*) FILTER (
        WHERE t.reporting_status = 'Completed'
    ) AS completed_training,

    COUNT(*) FILTER (
        WHERE t.reporting_status = 'Pending'
    ) AS pending_training,

    COUNT(*) FILTER (
        WHERE t.reporting_status = 'Overdue'
    ) AS overdue_training,

    ROUND(
        COUNT(*) FILTER (
            WHERE t.reporting_status = 'Completed'
        ) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS training_compliance_pct

FROM analytics.vw_training_detail t

JOIN warehouse.dim_facility f
    ON t.facility_id = f.facility_id

JOIN warehouse.dim_department d
    ON t.department_id = d.department_id

GROUP BY
    reporting_month,
    t.facility_id,
    f.country,
    f.city,
    t.department_id,
    d.department_name;


-- ==========================================
-- 4. INSPECTION PERFORMANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_inspection_performance
AS

SELECT
    DATE_TRUNC('month', i.inspection_date)::DATE
        AS reporting_month,

    i.facility_id,
    f.country,
    f.city,

    i.department_id,
    d.department_name,

    COUNT(*) AS total_inspections,

    COUNT(*) FILTER (
        WHERE i.result = 'Pass'
    ) AS passed_inspections,

    COUNT(*) FILTER (
        WHERE i.result = 'Fail'
    ) AS failed_inspections,

    ROUND(
        AVG(i.compliance_score)::NUMERIC,
        2
    ) AS avg_compliance_score,

    ROUND(
        COUNT(*) FILTER (
            WHERE i.result = 'Pass'
        ) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS inspection_pass_rate

FROM warehouse.fact_inspections i

JOIN warehouse.dim_facility f
    ON i.facility_id = f.facility_id

JOIN warehouse.dim_department d
    ON i.department_id = d.department_id

CROSS JOIN analytics.vw_reporting_period p

WHERE i.inspection_date <= p.reporting_end

GROUP BY
    reporting_month,
    i.facility_id,
    f.country,
    f.city,
    i.department_id,
    d.department_name;


-- ==========================================
-- 5. CORRECTIVE ACTION STATUS
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_corrective_action_detail
AS

SELECT
    a.*,

    CASE
        WHEN a.closed_date <= p.reporting_end
            THEN 'Closed'

        WHEN a.status = 'In Progress'
            THEN 'In Progress'

        ELSE 'Open'
    END AS reporting_status,

    CASE
        WHEN a.closed_date <= p.reporting_end
            THEN a.closed_date - a.created_date

        ELSE NULL
    END AS resolution_days,

    CASE
        WHEN a.due_date < p.reporting_end
        AND (
            a.closed_date IS NULL
            OR a.closed_date > p.reporting_end
        )
            THEN TRUE

        ELSE FALSE
    END AS is_overdue

FROM warehouse.fact_corrective_actions a

CROSS JOIN analytics.vw_reporting_period p

WHERE a.created_date <= p.reporting_end;


-- ==========================================
-- 6. CORRECTIVE ACTION PERFORMANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_corrective_action_performance
AS

SELECT
    DATE_TRUNC('month', a.created_date)::DATE
        AS reporting_month,

    a.facility_id,
    f.country,
    f.city,

    a.department_id,
    d.department_name,

    COUNT(*) AS total_actions,

    COUNT(*) FILTER (
        WHERE a.reporting_status = 'Closed'
    ) AS closed_actions,

    COUNT(*) FILTER (
        WHERE a.reporting_status <> 'Closed'
    ) AS unresolved_actions,

    COUNT(*) FILTER (
        WHERE a.is_overdue
    ) AS overdue_actions,

    COUNT(*) FILTER (
        WHERE a.priority = 'Critical'
        AND a.reporting_status <> 'Closed'
    ) AS unresolved_critical_actions,

    ROUND(
        COUNT(*) FILTER (
            WHERE a.reporting_status = 'Closed'
        ) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS action_closure_rate,

    ROUND(
        AVG(a.resolution_days)::NUMERIC,
        2
    ) AS avg_resolution_days

FROM analytics.vw_corrective_action_detail a

JOIN warehouse.dim_facility f
    ON a.facility_id = f.facility_id

JOIN warehouse.dim_department d
    ON a.department_id = d.department_id

GROUP BY
    reporting_month,
    a.facility_id,
    f.country,
    f.city,
    a.department_id,
    d.department_name;

COMMIT;
