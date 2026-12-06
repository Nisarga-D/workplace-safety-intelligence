
BEGIN;

-- ==========================================
-- 1. DAILY SAFETY PERFORMANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_daily_safety
AS

WITH incident_summary AS (

    SELECT
        incident_date,
        facility_id,
        department_id,
        shift_id,

        COUNT(*) AS total_incidents,

        SUM(recordable) AS recordable_incidents,

        SUM(dart_case) AS dart_cases,

        COUNT(*) FILTER (
            WHERE severity = 'Lost Time'
        ) AS lost_time_injuries,

        COUNT(*) FILTER (
            WHERE incident_type = 'Near Miss'
        ) AS near_misses,

        SUM(lost_workdays) AS lost_workdays

    FROM warehouse.fact_incidents

    GROUP BY
        incident_date,
        facility_id,
        department_id,
        shift_id
)

SELECT
    h.work_date,
    h.facility_id,
    f.country,
    f.city,
    f.facility_type,

    h.department_id,
    d.department_name,

    h.shift_id,
    s.shift_name,

    h.employee_count,
    h.hours_worked,
    h.hours_imputed,

    COALESCE(i.total_incidents, 0)
        AS total_incidents,

    COALESCE(i.recordable_incidents, 0)
        AS recordable_incidents,

    COALESCE(i.dart_cases, 0)
        AS dart_cases,

    COALESCE(i.lost_time_injuries, 0)
        AS lost_time_injuries,

    COALESCE(i.near_misses, 0)
        AS near_misses,

    COALESCE(i.lost_workdays, 0)
        AS lost_workdays

FROM warehouse.fact_work_hours h

LEFT JOIN incident_summary i
    ON h.work_date = i.incident_date
    AND h.facility_id = i.facility_id
    AND h.department_id = i.department_id
    AND h.shift_id = i.shift_id

JOIN warehouse.dim_facility f
    ON h.facility_id = f.facility_id

JOIN warehouse.dim_department d
    ON h.department_id = d.department_id

JOIN warehouse.dim_shift s
    ON h.shift_id = s.shift_id;


-- ==========================================
-- 2. GLOBAL SAFETY KPI SUMMARY
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_global_safety_kpis
AS

SELECT

    MIN(work_date) AS reporting_start,

    MAX(work_date) AS reporting_end,

    COUNT(DISTINCT facility_id)
        AS total_facilities,

    ROUND(SUM(hours_worked)::NUMERIC, 2)
        AS total_hours_worked,

    SUM(total_incidents)
        AS total_incidents,

    SUM(recordable_incidents)
        AS recordable_incidents,

    SUM(dart_cases)
        AS dart_cases,

    SUM(lost_time_injuries)
        AS lost_time_injuries,

    SUM(near_misses)
        AS near_misses,

    SUM(lost_workdays)
        AS lost_workdays,

    ROUND(
        SUM(recordable_incidents) * 200000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS trir,

    ROUND(
        SUM(dart_cases) * 200000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS dart_rate,

    ROUND(
        SUM(lost_time_injuries) * 1000000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS ltifr,

    ROUND(
        SUM(lost_workdays) * 200000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS severity_rate,

    COUNT(*) FILTER (
        WHERE hours_imputed = TRUE
    ) AS imputed_exposure_records

FROM analytics.vw_daily_safety;


-- ==========================================
-- 3. MONTHLY SAFETY PERFORMANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_monthly_safety
AS

SELECT

    DATE_TRUNC('month', work_date)::DATE
        AS reporting_month,

    facility_id,
    country,
    city,
    facility_type,
    department_id,
    department_name,
    shift_id,
    shift_name,

    SUM(hours_worked)
        AS total_hours_worked,

    SUM(total_incidents)
        AS total_incidents,

    SUM(recordable_incidents)
        AS recordable_incidents,

    SUM(dart_cases)
        AS dart_cases,

    SUM(lost_time_injuries)
        AS lost_time_injuries,

    SUM(near_misses)
        AS near_misses,

    SUM(lost_workdays)
        AS lost_workdays,

    ROUND(
        SUM(recordable_incidents) * 200000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS trir,

    ROUND(
        SUM(dart_cases) * 200000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS dart_rate,

    ROUND(
        SUM(lost_time_injuries) * 1000000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS ltifr,

    ROUND(
        SUM(lost_workdays) * 200000.0
        / NULLIF(SUM(hours_worked)::NUMERIC, 0),
        2
    ) AS severity_rate

FROM analytics.vw_daily_safety

GROUP BY
    DATE_TRUNC('month', work_date)::DATE,
    facility_id,
    country,
    city,
    facility_type,
    department_id,
    department_name,
    shift_id,
    shift_name;

COMMIT;
