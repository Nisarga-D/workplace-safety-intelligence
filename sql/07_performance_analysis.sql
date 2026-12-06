
BEGIN;

-- ==========================================
-- 1. FACILITY PERFORMANCE RANKING
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_facility_performance
AS

WITH facility_metrics AS (

    SELECT
        facility_id,
        country,
        city,
        facility_type,

        SUM(total_hours_worked) AS hours_worked,

        SUM(total_incidents) AS total_incidents,

        SUM(recordable_incidents) AS recordable_incidents,

        SUM(dart_cases) AS dart_cases,

        SUM(lost_workdays) AS lost_workdays,

        ROUND(
            SUM(recordable_incidents) * 200000.0
            / NULLIF(SUM(total_hours_worked)::NUMERIC, 0),
            2
        ) AS trir,

        ROUND(
            SUM(dart_cases) * 200000.0
            / NULLIF(SUM(total_hours_worked)::NUMERIC, 0),
            2
        ) AS dart_rate

    FROM analytics.vw_monthly_safety

    GROUP BY
        facility_id,
        country,
        city,
        facility_type
),

ranked_facilities AS (

    SELECT
        *,

        DENSE_RANK() OVER (
            ORDER BY trir DESC
        ) AS global_risk_rank,

        DENSE_RANK() OVER (
            PARTITION BY country
            ORDER BY trir DESC
        ) AS country_risk_rank,

        NTILE(4) OVER (
            ORDER BY trir DESC, facility_id
        ) AS risk_quartile

    FROM facility_metrics
)

SELECT
    *,

    CASE
        WHEN risk_quartile = 1 THEN 'High'
        WHEN risk_quartile = 2 THEN 'Elevated'
        WHEN risk_quartile = 3 THEN 'Moderate'
        ELSE 'Low'
    END AS relative_risk_category

FROM ranked_facilities;


-- ==========================================
-- 2. MONTH-OVER-MONTH PERFORMANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_monthly_trends
AS

WITH monthly_metrics AS (

    SELECT
        reporting_month,

        SUM(total_hours_worked) AS hours_worked,

        SUM(total_incidents) AS total_incidents,

        SUM(recordable_incidents) AS recordable_incidents,

        SUM(dart_cases) AS dart_cases,

        ROUND(
            SUM(recordable_incidents) * 200000.0
            / NULLIF(SUM(total_hours_worked)::NUMERIC, 0),
            4
        ) AS trir

    FROM analytics.vw_monthly_safety

    GROUP BY reporting_month
),

trend_metrics AS (

    SELECT
        *,

        LAG(trir) OVER (
            ORDER BY reporting_month
        ) AS previous_month_trir,

        LAG(trir, 12) OVER (
            ORDER BY reporting_month
        ) AS previous_year_trir,

        ROUND(
            AVG(trir) OVER (
                ORDER BY reporting_month
                ROWS BETWEEN 2 PRECEDING
                AND CURRENT ROW
            ),
            4
        ) AS rolling_3month_avg_trir

    FROM monthly_metrics
)

SELECT
    *,

    ROUND(
        (trir - previous_month_trir) * 100.0
        / NULLIF(previous_month_trir, 0),
        2
    ) AS mom_change_pct,

    ROUND(
        (trir - previous_year_trir) * 100.0
        / NULLIF(previous_year_trir, 0),
        2
    ) AS yoy_change_pct,

    CASE
        WHEN previous_month_trir IS NULL
            THEN 'No Prior Data'

        WHEN trir < previous_month_trir
            THEN 'Improving'

        WHEN trir > previous_month_trir
            THEN 'Deteriorating'

        ELSE 'Stable'
    END AS performance_direction

FROM trend_metrics;


-- ==========================================
-- 3. DEPARTMENT AND SHIFT PERFORMANCE
-- ==========================================

CREATE OR REPLACE VIEW analytics.vw_department_shift_risk
AS

WITH department_metrics AS (

    SELECT
        department_id,
        department_name,
        shift_id,
        shift_name,

        SUM(total_hours_worked) AS hours_worked,

        SUM(total_incidents) AS total_incidents,

        SUM(recordable_incidents) AS recordable_incidents,

        SUM(lost_time_injuries) AS lost_time_injuries,

        ROUND(
            SUM(recordable_incidents) * 200000.0
            / NULLIF(SUM(total_hours_worked)::NUMERIC, 0),
            2
        ) AS trir,

        ROUND(
            SUM(dart_cases) * 200000.0
            / NULLIF(SUM(total_hours_worked)::NUMERIC, 0),
            2
        ) AS dart_rate

    FROM analytics.vw_monthly_safety

    GROUP BY
        department_id,
        department_name,
        shift_id,
        shift_name
)

SELECT
    *,

    DENSE_RANK() OVER (
        ORDER BY trir DESC
    ) AS risk_rank,

    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY trir DESC
    ) AS shift_risk_rank

FROM department_metrics;

COMMIT;
