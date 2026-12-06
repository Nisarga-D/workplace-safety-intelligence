
# Business Requirements Document (BRD)

## Project: Workplace Safety Performance & Risk Intelligence

**Project Type:** Business Intelligence and Operational Analytics  
**Industry:** Cross-industry Workplace Safety and Operations  
**Version:** 1.0  
**Reporting Period:** 01 January 2024 – 30 December 2025  
**Data Source:** Synthetic operational data  
**Status:** Implemented – Portfolio Project  

---

## 1. Executive Summary

Organizations operating across multiple facilities, departments, 
countries and shifts require consistent visibility into workplace 
safety performance.

Fragmented reporting, inconsistent metric definitions and manual 
reporting processes can make it difficult to identify operational 
risks, monitor safety programmes and prioritize corrective actions.

This project develops a centralized business intelligence solution 
that integrates operational exposure, safety incidents, employee 
training, inspections and corrective actions into a unified 
analytical and reporting environment.

The solution combines Python-based ETL, PostgreSQL, SQL analytical 
views, Power BI dashboards and automated Excel reporting to support 
data-driven operational decision-making.

## 2. Business Problem

The project addresses the following hypothetical business challenges:

- Fragmented safety data across operational functions.
- Inconsistent safety performance metrics across facilities.
- Limited visibility into high-risk departments and shifts.
- Difficulty comparing facilities with different working hours.
- Manual and repetitive reporting processes.
- Limited monitoring of training compliance and corrective actions.
- Incomplete or inconsistent source data.
- Lack of centralized historical performance reporting.

## 3. Business Objectives

| ID | Business Objective |
|---|---|
| BO-01 | Establish a centralized safety reporting environment. |
| BO-02 | Standardize safety metrics across operational locations. |
| BO-03 | Identify high-risk facilities, departments and shifts. |
| BO-04 | Monitor incident patterns and reported contributing factors. |
| BO-05 | Track training, inspection and corrective action performance. |
| BO-06 | Reduce manual reporting through refresh automation. |
| BO-07 | Improve reporting reliability through data quality controls. |
| BO-08 | Enable consistent reporting across Power BI and Excel. |

## 4. Stakeholder Identification

The following stakeholder groups represent intended business users 
of the proposed solution.

| Stakeholder | Business Requirement |
|---|---|
| Executive Leadership | Consolidated safety performance and strategic risk visibility. |
| Safety Managers | Incident trends, severity and reported root causes. |
| Facility Managers | Facility-level benchmarking and operational performance. |
| Operations Managers | Department and shift-level risk identification. |
| Training Teams | Training completion and overdue assignment monitoring. |
| Compliance Teams | Inspection results and corrective action tracking. |
| Business Analysts | Standardized metrics, reporting and analytical capabilities. |
| Data Engineering Teams | Reliable pipelines, structured data and reusable analytical assets. |

## 5. Project Scope

### 5.1 In Scope

- Synthetic operational data covering 30 facilities across six countries.
- Six operational departments and three working shifts.
- Approximately two years of historical reporting.
- Incident and working-hours analysis.
- Facility and operational risk benchmarking.
- Training compliance monitoring.
- Inspection performance analysis.
- Corrective action tracking.
- Data profiling, cleaning and transformation.
- Relational data warehouse development.
- SQL-based analytical reporting views.
- Interactive Power BI dashboards.
- Excel Power Query, PivotTables, PivotCharts and slicers.
- VBA-based report refresh automation.
- Cross-platform KPI reconciliation.

### 5.2 Out of Scope

- Real-time IoT or sensor-based monitoring.
- Live integration with enterprise production systems.
- Individual employee-level risk prediction.
- Automated incident prevention systems.
- Regulatory certification or compliance auditing.
- Production cloud deployment.
- Causal evaluation of safety programme effectiveness.

## 6. Functional Requirements

| ID | Functional Requirement | Priority |
|---|---|---|
| FR-01 | Ingest operational datasets into a centralized database. | High |
| FR-02 | Detect missing values, duplicates and inconsistent categories. | High |
| FR-03 | Transform source data into structured analytical tables. | High |
| FR-04 | Maintain standardized safety KPI definitions. | High |
| FR-05 | Calculate exposure-adjusted incident rates. | High |
| FR-06 | Support filtering by year, country, facility and department. | High |
| FR-07 | Support shift-level filtering for applicable operational metrics. | High |
| FR-08 | Compare safety performance across facilities. | High |
| FR-09 | Analyze incident types, severity and reported root causes. | High |
| FR-10 | Monitor monthly safety performance trends. | High |
| FR-11 | Monitor training completion and overdue assignments. | High |
| FR-12 | Track inspection pass rates and compliance performance. | High |
| FR-13 | Monitor corrective action closure and unresolved critical actions. | High |
| FR-14 | Provide refreshable Excel-based operational reporting. | Medium |
| FR-15 | Provide one-click report refresh through VBA. | Medium |
| FR-16 | Monitor data completeness and imputed exposure records. | High |
| FR-17 | Reconcile headline KPIs across reporting platforms. | High |

## 7. Non-Functional Requirements

| ID | Requirement | Description |
|---|---|---|
| NFR-01 | Data Integrity | Maintain unique identifiers and valid relational mappings. |
| NFR-02 | Accuracy | Apply consistent metric definitions across reporting platforms. |
| NFR-03 | Usability | Provide understandable dashboards and interactive filters. |
| NFR-04 | Maintainability | Separate ETL, SQL, reporting and documentation components. |
| NFR-05 | Reproducibility | Support repeatable synthetic data generation and processing. |
| NFR-06 | Security | Keep database credentials outside version-controlled source code. |
| NFR-07 | Scalability | Support future expansion of facilities and reporting periods. |
| NFR-08 | Transparency | Document data assumptions, limitations and quality treatments. |

## 8. Key Performance Indicators

### Safety Performance

- Total Incidents
- Recordable Incidents
- Total Recordable Incident Rate (TRIR)
- Days Away, Restricted or Transferred Rate (DART Rate)
- Lost Time Injury Frequency Rate (LTIFR)
- Lost Time Injuries
- Lost Workdays
- Near Misses
- Total Working Hours

### Operational Risk

- Facility Risk Rank
- Facility-level TRIR
- Department-level TRIR
- Shift-level TRIR
- Rolling Three-Month TRIR

### Safety Programme Performance

- Training Compliance Percentage
- Overdue Training Assignments
- Inspection Pass Rate
- Average Compliance Score
- Corrective Action Closure Rate
- Critical Unresolved Actions
- Average Resolution Days

### Data Quality

- Exposure Data Completeness Percentage
- Imputed Exposure Records
- Duplicate Records
- Missing Values
- ETL Reconciliation Results

Detailed definitions and calculation methodologies are maintained 
in the separate KPI Dictionary.

## 9. Reporting Requirements

### 9.1 Executive Safety Overview

Purpose: Provide leadership with consolidated safety performance 
and emerging risk visibility.

Key reporting components:

- Headline safety KPIs.
- Monthly safety performance trends.
- Rolling three-month TRIR.
- Country-level performance comparison.
- Highest-risk facilities by TRIR.
- Exposure data quality indicators.

### 9.2 Facility and Operational Risk

Purpose: Enable operational managers to identify and prioritize 
higher-risk operational areas.

Key reporting components:

- Facility risk benchmarking.
- Department and shift risk matrix.
- Facility performance scorecard.
- Exposure-adjusted safety metrics.
- Interactive operational filters.

### 9.3 Incident and Root Cause Analysis

Purpose: Support investigation of incident patterns and reported 
contributing factors.

Key reporting components:

- Incident type distribution.
- Incident severity distribution.
- Reported root cause analysis.
- Monthly incident trends.
- Recordable incidents, near misses and lost time injuries.

### 9.4 Safety Programme Monitoring

Purpose: Monitor the performance of preventive and corrective 
safety activities.

Key reporting components:

- Training compliance by department.
- Inspection performance.
- Corrective actions by priority and status.
- Critical unresolved actions.
- Average resolution time.
- Monthly programme performance.

### 9.5 Excel Operational Reporting

Purpose: Provide an alternative reporting interface for operational 
users who require spreadsheet-based analysis.

Capabilities:

- PostgreSQL connectivity through ODBC.
- Power Query data integration and transformation.
- PivotTables and PivotCharts.
- Interactive slicers.
- VBA-based report refresh.
- KPI reconciliation against Power BI.

## 10. Business Rules

- Safety incident rates must account for working-hour exposure.
- Aggregate incident rates must be calculated using aggregated 
  incident counts and working hours, rather than averaging rates.
- Near misses must not be classified as recordable injuries.
- Duplicate incident records must not inflate incident counts.
- Missing exposure values must be treated transparently.
- Missing root cause values must remain identifiable as Unknown.
- Reporting must respect the defined reporting cutoff.
- Training and corrective action statuses must be interpreted 
  according to the reporting cutoff.
- Shift filters must only apply to datasets containing shift-level 
  information.
- Reported contributing factors must not be interpreted as 
  independently verified causal relationships.

## 11. Acceptance Criteria

| ID | Acceptance Criterion |
|---|---|
| AC-01 | Operational datasets are successfully processed and loaded into PostgreSQL. |
| AC-02 | Incident records have unique identifiers after cleaning. |
| AC-03 | Analytical SQL views return usable reporting datasets. |
| AC-04 | Power BI contains four functional analytical dashboards. |
| AC-05 | Applicable dashboard filters update relevant metrics. |
| AC-06 | Facility comparisons use exposure-adjusted incident rates. |
| AC-07 | Excel successfully retrieves PostgreSQL data. |
| AC-08 | PivotTables, PivotCharts and slicers support interactive analysis. |
| AC-09 | The VBA refresh macro executes successfully. |
| AC-10 | Headline Excel and Power BI KPIs reconcile within reporting precision. |
| AC-11 | Data quality issues and treatments are documented. |
| AC-12 | Synthetic data and analytical limitations are clearly disclosed. |

## 12. Assumptions and Constraints

- All operational data is synthetically generated.
- Stakeholder requirements represent a hypothetical business scenario.
- No confidential organizational or employee data is used.
- The reporting period ends on 30 December 2025.
- Training, inspection and corrective action data are simulated.
- Observed relationships do not establish causation.
- Facility risk rankings depend on the selected reporting context.
- The solution operates in a local development environment.
- Production deployment would require additional security, access 
  management, performance testing and governance controls.

## 13. Expected Business Value

The proposed solution is designed to support:

- Faster identification of higher-risk operational areas.
- Consistent safety performance reporting.
- Improved visibility into unresolved corrective actions.
- Better prioritization of operational safety reviews.
- Reduced dependence on repetitive manual reporting.
- Improved transparency of data quality issues.
- Reusable analytical datasets for future reporting requirements.
- More informed discussions between operational, safety and 
  leadership stakeholders.

These benefits represent intended business outcomes and have not 
been measured in a live organizational environment.

## 14. Deliverables

- Synthetic operational datasets.
- Python ETL pipeline.
- PostgreSQL relational data warehouse.
- SQL analytical views.
- Power BI semantic model and four dashboards.
- Excel macro-enabled analytical workbook.
- Data quality and ETL reconciliation reports.
- Business Requirements Document.
- KPI Dictionary.
- Technical Architecture Document.
- Business Insights Report.
- BI Development Roadmap.

---

**Disclaimer:** This is an independent business intelligence 
portfolio project developed using synthetic data. It does not 
represent the actual safety performance of any organization.
