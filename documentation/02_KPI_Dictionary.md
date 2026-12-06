
# KPI Dictionary and Metric Definitions

## Workplace Safety Performance & Risk Intelligence

**Version:** 1.0  
**Reporting Period:** 01 January 2024 – 30 December 2025  
**Data Source:** Synthetic operational data  

---

## 1. Purpose

This document establishes standardized definitions, calculation 
methodologies, data sources and business interpretations for the 
key performance indicators used throughout the analytical solution.

The objective is to ensure consistent metric interpretation across 
PostgreSQL analytical views, Power BI dashboards and Excel reports.

## 2. Metric Classification

| Category | Purpose |
|---|---|
| Lagging Indicators | Measure incidents and historical safety outcomes. |
| Leading Indicators | Monitor preventive safety activities. |
| Exposure Indicators | Measure operational working-hour exposure. |
| Operational Risk Indicators | Identify higher-risk operational areas. |
| Data Quality Indicators | Monitor reporting completeness and reliability. |

## 3. Safety Performance Metrics

### KPI-01: Total Incidents

- Definition: Total number of reported safety events, including near misses.
- Formula: COUNT(incident_id)
- Source: warehouse.fact_incidents
- Unit: Count
- Desired Direction: Context-dependent.
- Business Purpose: Monitor reported incident volume.
- Interpretation: Higher reporting volumes may reflect increased risk,
  improved reporting culture or changes in operational exposure.

### KPI-02: Recordable Incidents

- Definition: Incidents classified as recordable under the project's 
  simulated classification rules.
- Formula: SUM(recordable)
- Source: warehouse.fact_incidents
- Unit: Count
- Desired Direction: Lower.
- Business Purpose: Monitor more significant workplace injuries.
- Classification: Medical Treatment, Restricted Duty and Lost Time.

### KPI-03: Total Recordable Incident Rate (TRIR)

- Definition: Recordable incidents normalized by working-hour exposure.
- Formula:

  TRIR = (Recordable Incidents × 200,000) / Total Working Hours

- Sources:
  - warehouse.fact_incidents
  - warehouse.fact_work_hours
- Unit: Incidents per 200,000 working hours.
- Desired Direction: Lower.
- Business Purpose: Compare safety performance across facilities 
  with different operational sizes.
- Normalization: 200,000 hours represent approximately 100 
  full-time employees working 2,000 hours annually.

### KPI-04: DART Cases

- Definition: Incidents involving days away from work, restricted 
  duties or job transfer.
- Formula: SUM(dart_case)
- Source: warehouse.fact_incidents
- Unit: Count
- Desired Direction: Lower.
- Project Classification: Restricted Duty and Lost Time incidents.

### KPI-05: DART Rate

- Definition: DART cases normalized by working-hour exposure.
- Formula:

  DART Rate = (DART Cases × 200,000) / Total Working Hours

- Sources:
  - warehouse.fact_incidents
  - warehouse.fact_work_hours
- Unit: Cases per 200,000 working hours.
- Desired Direction: Lower.
- Business Purpose: Monitor incidents resulting in significant 
  operational or employee work disruption.

### KPI-06: Lost Time Injuries

- Definition: Number of incidents classified as Lost Time.
- Formula: COUNT(incidents WHERE severity = 'Lost Time')
- Source: warehouse.fact_incidents
- Unit: Count
- Desired Direction: Lower.
- Business Purpose: Monitor injuries resulting in absence from work.

### KPI-07: Lost Time Injury Frequency Rate (LTIFR)

- Definition: Lost time injuries normalized by working-hour exposure.
- Formula:

  LTIFR = (Lost Time Injuries × 1,000,000) / Total Working Hours

- Sources:
  - warehouse.fact_incidents
  - warehouse.fact_work_hours
- Unit: Injuries per 1,000,000 working hours.
- Desired Direction: Lower.
- Business Purpose: Compare the frequency of lost time injuries.
- Note: LTIFR and TRIR use different normalization constants.

### KPI-08: Lost Workdays

- Definition: Total working days lost due to reported injuries.
- Formula: SUM(lost_workdays)
- Source: warehouse.fact_incidents
- Unit: Days
- Desired Direction: Lower.
- Business Purpose: Assess the operational impact of workplace injuries.

### KPI-09: Near Misses

- Definition: Reported events that did not result in injury but 
  had the potential to cause harm.
- Formula: COUNT(incidents WHERE severity = 'Near Miss')
- Source: warehouse.fact_incidents
- Unit: Count
- Desired Direction: Context-dependent.
- Business Purpose: Identify potential hazards and monitor reporting.
- Interpretation: Increased near-miss reporting does not necessarily 
  indicate deteriorating safety performance.

## 4. Operational Exposure Metrics

### KPI-10: Total Working Hours

- Definition: Aggregate working-hour exposure across selected 
  facilities, departments, shifts and reporting periods.
- Formula: SUM(hours_worked)
- Source: warehouse.fact_work_hours
- Unit: Hours
- Business Purpose: Provide the denominator for normalized safety rates.
- Note: Includes documented imputed exposure values.

### KPI-11: Total Facilities

- Definition: Number of distinct facilities within the applicable 
  facility selection.
- Formula: DISTINCTCOUNT(facility_id)
- Source: Facility dimension.
- Unit: Count
- Business Purpose: Establish the operational reporting scope.

## 5. Operational Risk and Trend Metrics

### KPI-12: Facility Risk Rank

- Definition: Relative facility ranking based on TRIR.
- Calculation: Rank facilities by TRIR in descending order.
- Unit: Rank
- Interpretation: Rank 1 represents the highest observed TRIR 
  within the applicable comparison context.
- Business Purpose: Prioritize facilities for further safety review.
- Limitation: Rankings may be unstable when exposure volumes are low.

### KPI-13: Rolling Three-Month TRIR

- Definition: Exposure-adjusted TRIR calculated across a rolling 
  three-month reporting window.
- Formula:

  Rolling TRIR =
  (Recordable Incidents in Rolling Period × 200,000)
  / Working Hours in Rolling Period

- Unit: Incidents per 200,000 working hours.
- Business Purpose: Reduce short-term fluctuations and identify 
  broader safety performance trends.
- Rule: Calculate using aggregated counts and exposure rather than 
  averaging monthly TRIR values.
- Limitation: Initial reporting windows may contain less than 
  three months of historical data.

### KPI-14: Previous Month TRIR

- Definition: TRIR calculated for the preceding monthly period.
- Business Purpose: Support month-over-month performance comparisons.

### KPI-15: Previous Year TRIR

- Definition: TRIR calculated for the corresponding reporting 
  period in the previous year.
- Business Purpose: Support year-over-year performance comparisons.

### Period-over-Period Change Methodology

Month-over-month percentage change:

  ((Current TRIR - Previous Month TRIR)
  / Previous Month TRIR) × 100

Year-over-year percentage change:

  ((Current TRIR - Previous Year TRIR)
  / Previous Year TRIR) × 100

Interpretation:

- Positive change indicates an increase in the incident rate.
- Negative change indicates a reduction in the incident rate.
- Comparisons are undefined when the previous rate is zero or absent.

## 6. Training Performance Metrics

### KPI-16: Total Training Assignments

- Definition: Total number of training assignments within the 
  selected reporting context.
- Formula: COUNT(training_id)
- Source: Training reporting dataset.
- Unit: Count

### KPI-17: Completed Training

- Definition: Training assignments completed by the reporting cutoff.
- Formula: COUNT(training records with reporting_status = 'Completed')
- Unit: Count

### KPI-18: Training Compliance Percentage

- Definition: Proportion of assigned training completed by the 
  reporting cutoff.
- Formula:

  Training Compliance % =
  (Completed Training / Total Training Assignments) × 100

- Unit: Percentage
- Desired Direction: Higher.
- Business Purpose: Monitor training completion performance.
- Limitation: This measures completion, not demonstrated competence
  or necessarily on-time completion.

### KPI-19: Overdue Training

- Definition: Training assignments not completed by the reporting 
  cutoff whose due dates have passed.
- Formula: COUNT(training records with reporting_status = 'Overdue')
- Unit: Count
- Desired Direction: Lower.
- Business Purpose: Identify outstanding training obligations.

## 7. Inspection Performance Metrics

### KPI-20: Total Inspections

- Definition: Number of completed inspection records.
- Formula: COUNT(inspection_id)
- Source: warehouse.fact_inspections
- Unit: Count

### KPI-21: Passed Inspections

- Definition: Number of inspections classified as Pass.
- Formula: COUNT(inspections WHERE result = 'Pass')
- Unit: Count

### KPI-22: Failed Inspections

- Definition: Number of inspections classified as Fail.
- Formula: COUNT(inspections WHERE result = 'Fail')
- Unit: Count

### KPI-23: Inspection Pass Rate

- Definition: Proportion of inspections meeting the simulated 
  compliance threshold.
- Formula:

  Inspection Pass Rate % =
  (Passed Inspections / Total Inspections) × 100

- Unit: Percentage
- Desired Direction: Higher.
- Business Purpose: Monitor inspection performance.
- Project Rule: Compliance scores of at least 80 are classified 
  as Pass.

### KPI-24: Average Compliance Score

- Definition: Arithmetic mean of inspection compliance scores.
- Formula: AVG(compliance_score)
- Unit: Score out of 100.
- Desired Direction: Higher.
- Business Purpose: Monitor overall inspection compliance performance.

## 8. Corrective Action Metrics

### KPI-25: Total Corrective Actions

- Definition: Total corrective action records within the selected 
  reporting context.
- Formula: COUNT(action_id)
- Source: Corrective action reporting dataset.
- Unit: Count

### KPI-26: Closed Corrective Actions

- Definition: Corrective actions closed by the reporting cutoff.
- Formula: COUNT(actions with reporting_status = 'Closed')
- Unit: Count

### KPI-27: Unresolved Corrective Actions

- Definition: Corrective actions not closed by the reporting cutoff.
- Formula: Total Corrective Actions - Closed Corrective Actions
- Unit: Count
- Desired Direction: Lower.

### KPI-28: Action Closure Rate

- Definition: Proportion of corrective actions closed by the 
  reporting cutoff.
- Formula:

  Action Closure Rate % =
  (Closed Corrective Actions / Total Corrective Actions) × 100

- Unit: Percentage
- Desired Direction: Higher.
- Business Purpose: Monitor corrective action completion.
- Limitation: Closure does not independently establish that a 
  hazard has been eliminated.

### KPI-29: Critical Unresolved Actions

- Definition: Corrective actions classified as Critical that 
  remain unresolved at the reporting cutoff.
- Formula: COUNT(actions WHERE priority = 'Critical'
  AND reporting_status is not 'Closed')
- Unit: Count
- Desired Direction: Lower.
- Business Purpose: Prioritize critical outstanding safety issues.

### KPI-30: Average Resolution Days

- Definition: Average elapsed calendar days between corrective 
  action creation and closure for actions closed by the cutoff.
- Formula:

  Average Resolution Days =
  SUM(Resolution Days for Closed Actions)
  / Number of Closed Actions

- Unit: Days
- Desired Direction: Lower, subject to closure quality.
- Business Purpose: Assess corrective action resolution efficiency.
- Limitation: Excludes unresolved actions and therefore does not 
  measure the age of the entire outstanding backlog.

## 9. Data Quality Metrics

### KPI-31: Imputed Exposure Records

- Definition: Number of working-hour records whose missing exposure 
  values were replaced during ETL.
- Formula: COUNT(work-hour records flagged as imputed)
- Source: warehouse.fact_work_hours
- Unit: Count
- Business Purpose: Monitor reliance on estimated exposure data.

### KPI-32: Exposure Data Completeness

- Definition: Percentage of exposure records containing original 
  working-hour values before imputation.
- Formula:

  Exposure Data Completeness % =
  ((Total Exposure Records - Imputed Exposure Records)
  / Total Exposure Records) × 100

- Unit: Percentage
- Desired Direction: Higher.
- Business Purpose: Assess the completeness of original exposure data.
- Note: Completeness is not equivalent to overall data accuracy.

## 10. Metric Aggregation and Filtering Rules

### 10.1 Weighted Rate Calculation

Incident rates must be recalculated from aggregated incident 
counts and working hours.

Incorrect approach:

  Overall TRIR = AVERAGE(Facility TRIR)

Correct approach:

  Overall TRIR =
  (SUM(Recordable Incidents) × 200,000)
  / SUM(Working Hours)

This prevents facilities with different exposure volumes from 
receiving inappropriate equal weighting.

### 10.2 Percentage Aggregation

Training compliance, inspection pass rates and corrective action 
closure rates must be calculated using aggregated numerators and 
denominators rather than simple averages of subgroup percentages.

### 10.3 Division by Zero

Rate-based metrics must return a blank or null value when the 
denominator is zero or unavailable.

A missing denominator must not be interpreted as zero risk.

### 10.4 Reporting Dimensions

| Dimension | Applicable Reporting Areas |
|---|---|
| Date | All time-dependent reporting datasets |
| Country | All facility-linked reporting datasets |
| Facility | All facility-linked reporting datasets |
| Department | All department-linked reporting datasets |
| Shift | Incident and working-hour datasets |

Shift-level analysis is not applicable to training, inspections 
or corrective actions because these datasets do not contain 
shift-level information.

### 10.5 Reporting Cutoff

The reporting cutoff is 30 December 2025.

Training completions and corrective action closures occurring 
after the cutoff must not be counted as completed or closed 
within the reporting period.

Monthly training and corrective action metrics represent assignment 
or creation cohorts evaluated at the reporting cutoff. Recent 
cohorts may have had insufficient time to complete or close.

These metrics should not be interpreted as historical month-end 
status snapshots.

## 11. Cross-Platform KPI Validation

Headline metrics were compared across the Power BI and Excel 
reporting environments.

| Metric | Validated Reporting Value |
|---|---:|
| Total Incidents | 10,616 |
| Total Facilities | 30 |
| TRIR | 6.13 |
| DART Rate | 2.96 |
| LTIFR | 5.90 |
| Lost Time Injuries | 856 |
| Near Misses | 1,628 |
| Training Compliance | 86.09% |
| Inspection Pass Rate | 46.03% |
| Action Closure Rate | 76.75% |
| Critical Unresolved Actions | 171 |
| Average Resolution Days | 30.21 |
| Imputed Exposure Records | 394 |
| Exposure Data Completeness | 99.90% |

Values are presented at dashboard reporting precision.

Headline safety and exposure KPIs were reconciled between Excel 
and Power BI. Programme metrics are recorded from the Power BI 
reporting output.

## 12. Metric Governance

| Responsibility | Proposed Owner |
|---|---|
| Safety metric definitions | Safety Management |
| Operational reporting requirements | Business Analysis |
| Source data quality | Data Engineering |
| Metric implementation | Business Intelligence |
| Reporting validation | Business Analysis and BI |
| Corrective action monitoring | Operations and Safety Management |

These responsibilities represent a proposed governance model 
for a hypothetical organizational implementation.

Any future change to a metric definition, normalization constant 
or reporting rule should be documented and reflected consistently 
across reporting platforms.

## 13. Analytical Limitations

- All metrics are calculated from synthetic operational data.
- Metric classifications are simplified for demonstration purposes.
- Results do not represent actual organizational safety performance.
- Incident reporting volume may be influenced by reporting practices.
- Exposure-adjusted rates may be unstable for small populations.
- Training completion does not establish training effectiveness.
- Inspection scores do not independently establish regulatory compliance.
- Corrective action closure does not guarantee hazard elimination.
- Reported root causes do not establish causal relationships.
- Imputed working hours introduce estimation uncertainty.
- Programme completion metrics are affected by cohort maturity.

---

This document is intended for business intelligence, analytical 
reporting and portfolio demonstration purposes. It is not a 
regulatory compliance certification.
