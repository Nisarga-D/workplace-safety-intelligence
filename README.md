

# Workplace Safety Performance & Risk Intelligence

### End-to-End Business Intelligence | Operational Risk Analytics | Automated Reporting

![Python](https://img.shields.io/badge/Python-ETL-3776AB)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Data_Warehouse-4169E1)
![SQL](https://img.shields.io/badge/SQL-Analytics-336791)
![Power BI](https://img.shields.io/badge/Power_BI-Dashboards-F2C811)
![Excel](https://img.shields.io/badge/Excel-Power_Query-217346)
![VBA](https://img.shields.io/badge/VBA-Automation-107C41)

## Project Overview

An end-to-end business intelligence solution designed to analyze 
workplace safety performance, identify operational risk patterns, 
monitor preventive safety programmes and support data-driven 
business decisions.

The project integrates Python-based ETL, PostgreSQL data 
warehousing, SQL analytics, Power BI dashboards and automated 
Excel reporting into a unified analytical environment.

Beyond dashboard development, the project covers business 
requirements, stakeholder needs, KPI standardization, data 
quality management, reporting validation, business recommendations 
and short-term and long-term BI development planning.

![Executive Safety Overview](screenshots/Power%20BI/01_executive_overview.png)

---

## Project at a Glance

| Metric | Scale |
|---|---:|
| Operational Fact Records | 443,816 |
| Total Working Hours | 145,044,121.60 |
| Facilities | 30 |
| Countries | 6 |
| Departments | 6 |
| Working Shifts | 3 |
| Reporting Days | 730 |
| Source Datasets | 8 |
| Operational Fact Tables | 5 |
| Dimension Tables | 4 |
| SQL Analytical Views | 12 |
| Power BI Model Relationships | 17 |
| Analytical Dashboard Pages | 4 |
| Business and Technical Documents | 6 |

**Reporting Period:** 01 January 2024 – 30 December 2025.

**Data Source:** Synthetic operational data.

**Development Environment:** Local PostgreSQL, Python, 
Power BI Desktop and Microsoft Excel.

---

## Table of Contents

- [Business Problem](#business-problem)
- [Business Objectives](#business-objectives)
- [System Architecture](#system-architecture)
- [Technology Stack](#technology-stack)
- [Data Engineering and ETL](#data-engineering-and-etl)
- [Data Warehouse and SQL Analytics](#data-warehouse-and-sql-analytics)
- [Power BI Dashboards](#power-bi-dashboards)
- [Excel Analytics and Reporting Automation](#excel-analytics-and-reporting-automation)
- [Key Performance Indicators](#key-performance-indicators)
- [Key Analytical Findings](#key-analytical-findings)
- [Business Recommendations](#business-recommendations)
- [Data Quality and Validation](#data-quality-and-validation)
- [Business Analysis Documentation](#business-analysis-documentation)
- [BI Development Roadmap](#bi-development-roadmap)
- [Repository Structure](#repository-structure)
- [Local Setup and Reproduction](#local-setup-and-reproduction)
- [Skills Demonstrated](#skills-demonstrated)
- [Limitations and Disclaimer](#limitations-and-disclaimer)

---

## Business Problem

Organizations operating across multiple facilities, countries, 
departments and working shifts require consistent visibility 
into workplace safety and operational risk.

Common business challenges include:

- Fragmented operational and safety datasets.
- Inconsistent KPI definitions across locations.
- Difficulty comparing facilities with different exposure levels.
- Limited visibility into department and shift-level risks.
- Incomplete monitoring of preventive safety programmes.
- Repetitive manual reporting processes.
- Data quality and reporting consistency issues.
- Limited visibility into outstanding corrective actions.

This project addresses these challenges through centralized 
data processing, standardized metrics, interactive reporting 
and structured business analysis.

---

## Business Objectives

- Establish a centralized analytical reporting environment.
- Define consistent safety performance metrics.
- Enable exposure-adjusted facility benchmarking.
- Identify higher-risk operational areas.
- Monitor incident severity and reported contributing factors.
- Track training, inspection and corrective action performance.
- Automate repetitive Excel reporting activities.
- Validate reporting consistency across analytical platforms.
- Develop actionable business recommendations.
- Establish a prioritized BI development roadmap.

### Intended Stakeholders

| Stakeholder | Analytical Requirement |
|---|---|
| Executive Leadership | Consolidated performance and strategic risk visibility |
| Safety Managers | Incident trends, severity and reported root causes |
| Facility Managers | Facility-level benchmarking |
| Operations Managers | Department and shift-level risk identification |
| Training Teams | Training completion and overdue assignment monitoring |
| Compliance Teams | Inspection and corrective action performance |
| Business Analysts | Standardized metrics and actionable insights |
| Data Engineering Teams | Reliable pipelines and reusable analytical assets |

Stakeholders represent hypothetical business users of the solution.

---

## System Architecture

The solution follows a layered business intelligence architecture 
that separates data ingestion, transformation, storage, 
analytical processing and business reporting.

```mermaid
flowchart TD
    A[Synthetic Operational Data] --> B[Raw CSV Datasets]
    B --> C[Python Data Profiling]
    C --> D[Python ETL Pipeline]
    D --> E[PostgreSQL Staging]
    E --> F[Dimensional Data Warehouse]
    F --> G[SQL Analytical Views]
    F --> H[Power BI Semantic Model]
    G --> I[Excel Power Query]
    F --> I
    H --> J[DAX Measures]
    J --> K[Power BI Dashboards]
    I --> L[Excel Analytical Reports]
    L --> M[VBA Refresh Automation]
    K --> N[KPI Reconciliation]
    M --> N
    N --> O[Business Insights and Recommendations]
    C --> P[Data Quality Reports]
    D --> P
```

### Architectural Principles

- Separation of ingestion, storage and reporting layers.
- Reusable analytical datasets.
- Consistent metric definitions.
- Preservation of operational data granularity.
- Transparent data quality treatment.
- Cross-platform reporting consistency.
- Maintainable and modular development.

---

## Technology Stack

| Technology | Application |
|---|---|
| Python | Synthetic data generation and ETL |
| Pandas | Data profiling and transformation |
| NumPy | Numerical processing |
| SQLAlchemy | Database connectivity |
| PostgreSQL | Relational data warehouse |
| SQL | Data modelling, aggregation and analytical views |
| Power BI | Interactive dashboards and semantic modelling |
| DAX | KPI calculations and time intelligence |
| Microsoft Excel | Operational reporting and validation |
| Power Query | Data extraction and transformation |
| PivotTables | Multidimensional data analysis |
| PivotCharts | Interactive spreadsheet visualization |
| VBA | Report refresh automation |
| ODBC | Excel database connectivity |
| Git | Version control |
| VS Code | Development environment |

---

## Data Engineering and ETL

### Source Datasets

The ETL pipeline processes eight synthetic operational datasets.

| Dataset | Description |
|---|---|
| facilities.csv | Facility identifiers and geographical attributes |
| departments.csv | Operational department information |
| shifts.csv | Working shift information |
| work_hours.csv | Daily operational exposure and employee counts |
| incidents.csv | Safety incidents, severity and reported root causes |
| training.csv | Safety training assignments and completion records |
| inspections.csv | Safety inspection results and compliance scores |
| corrective_actions.csv | Corrective action priorities, statuses and resolution dates |

### Operational Data Volume

| Fact Dataset | Records |
|---|---:|
| Working Hours | 394,200 |
| Safety Incidents | 10,616 |
| Training Assignments | 25,000 |
| Inspections | 6,000 |
| Corrective Actions | 8,000 |
| **Total Operational Fact Records** | **443,816** |

Dimension records are excluded from the operational fact record count.

### Data Processing Workflow

1. Generate synthetic operational datasets.
2. Profile source data and identify quality issues.
3. Remove duplicate incident records.
4. Standardize inconsistent categorical values.
5. Handle missing working-hour exposure.
6. Flag imputed exposure records.
7. Handle missing reported root cause values.
8. Apply reporting cutoff rules.
9. Transform datasets into analytical structures.
10. Load data into PostgreSQL.
11. Generate quality and reconciliation reports.

### ETL Scripts

| Script | Responsibility |
|---|---|
| [01_generate_data.py](etl/01_generate_data.py) | Generate synthetic operational datasets |
| [02_profile_data.py](etl/02_profile_data.py) | Profile source data and identify quality issues |
| [03_transform_load.py](etl/03_transform_load.py) | Transform and load operational datasets |
| [db_connection.py](etl/db_connection.py) | Manage PostgreSQL connectivity |

---

## Data Warehouse and SQL Analytics

The PostgreSQL database is organized into three logical layers.

| Schema | Purpose |
|---|---|
| Staging | Source-oriented data storage |
| Warehouse | Structured dimension and fact tables |
| Analytics | Reusable business reporting views |

### Dimensional Data Model

The warehouse follows a fact constellation architecture 
with shared dimensions across five operational fact tables.

```mermaid
flowchart LR
    DD[DimDate]
    DF[DimFacility]
    DP[DimDepartment]
    DS[DimShift]

    WH[FactWorkHours]
    IN[FactIncidents]
    TR[FactTraining]
    IS[FactInspections]
    CA[FactCorrectiveActions]

    DD --> WH
    DD --> IN
    DD --> TR
    DD --> IS
    DD --> CA

    DF --> WH
    DF --> IN
    DF --> TR
    DF --> IS
    DF --> CA

    DP --> WH
    DP --> IN
    DP --> TR
    DP --> IS
    DP --> CA

    DS --> WH
    DS --> IN
```

### Power BI Semantic Model

![Power BI Data Model](screenshots/Power%20BI/05_data_model.png)

The semantic model contains:

- Four shared dimension tables.
- Five operational fact tables.
- Seventeen active relationships.
- One-to-many dimensional relationships.
- Single-direction filter propagation.
- A centralized DAX measure table.

### Fact Table Granularity

| Fact Table | Grain |
|---|---|
| FactWorkHours | One record per date, facility, department and shift |
| FactIncidents | One record per unique safety incident |
| FactTraining | One record per training assignment |
| FactInspections | One record per inspection |
| FactCorrectiveActions | One record per corrective action |

Working-hour exposure and incident records are maintained 
at their respective levels of granularity.

This prevents duplication of working-hour exposure when 
calculating incident rates.

### SQL Analytical Views

| Analytical View | Business Purpose |
|---|---|
| vw_global_safety_kpis | Consolidated safety performance |
| vw_daily_safety | Daily safety performance analysis |
| vw_monthly_safety | Monthly safety metric aggregation |
| vw_monthly_trends | Historical performance trends |
| vw_facility_performance | Facility benchmarking |
| vw_department_shift_risk | Department and shift-level risk analysis |
| vw_training_compliance | Training completion monitoring |
| vw_training_detail | Detailed training reporting |
| vw_inspection_performance | Inspection performance monitoring |
| vw_corrective_action_performance | Corrective action metrics |
| vw_corrective_action_detail | Detailed corrective action tracking |
| vw_reporting_period | Reporting period and cutoff information |

### SQL Capabilities

- Relational joins.
- Grouped aggregations.
- Conditional metric calculations.
- Exposure-normalized incident rates.
- Temporal analysis.
- Facility-level comparisons.
- Database constraints and relationships.
- Database indexing.
- Reusable analytical views.

---

## Power BI Dashboards

The Power BI reporting environment consists of four analytical 
dashboard pages and a separate KPI validation page.

### 1. Executive Safety Overview

Provides consolidated visibility into workplace safety 
performance across the operational network.

**Key Features:**

- Executive KPI scorecards.
- Total and recordable incident monitoring.
- Monthly TRIR trends.
- Rolling three-month TRIR.
- Country-level benchmarking.
- Highest-risk facility comparisons.
- Exposure data quality indicators.
- Interactive reporting filters.

![Executive Safety Overview](screenshots/Power%20BI/01_executive_overview.png)

**Business Purpose:** Enable leadership to monitor overall 
safety performance and identify areas requiring further review.

---

### 2. Facility and Operational Risk

Supports identification and prioritization of operational 
areas requiring further safety review.

**Key Features:**

- Facility-level risk ranking.
- Department and shift-level risk matrix.
- Exposure-adjusted performance comparisons.
- Facility performance scorecards.
- Lost workday monitoring.
- Interactive operational filters.

![Facility and Operational Risk](screenshots/Power%20BI/02_facility_operational_risk.png)

**Business Purpose:** Support facility benchmarking and 
targeted operational risk assessments.

---

### 3. Incident and Root Cause Analysis

Provides detailed visibility into incident patterns, 
severity and reported contributing factors.

**Key Features:**

- Incident type distribution.
- Incident severity analysis.
- Reported root cause analysis.
- Monthly incident trends.
- Lost time injury monitoring.
- Near-miss analysis.
- Recordable incident monitoring.

![Incident and Root Cause Analysis](screenshots/Power%20BI/03_incident_root_cause.png)

**Business Purpose:** Identify recurring incident patterns 
and prioritize areas for further investigation.

Reported root causes are not treated as independently 
verified causal relationships.

---

### 4. Safety Programme Monitoring

Evaluates preventive and corrective safety activities.

**Key Features:**

- Training compliance monitoring.
- Inspection pass rate analysis.
- Corrective action closure monitoring.
- Critical unresolved actions.
- Average resolution duration.
- Monthly programme performance.
- Corrective action priority and status analysis.

![Safety Programme Monitoring](screenshots/Power%20BI/04_safety_programme_monitoring.png)

**Business Purpose:** Monitor preventive programme coverage 
and prioritize outstanding corrective actions.

### Interactive Reporting Dimensions

| Dimension | Reporting Coverage |
|---|---|
| Year | All applicable reporting datasets |
| Country | Facility-linked reporting datasets |
| Facility | Facility-linked reporting datasets |
| Department | Department-linked reporting datasets |
| Shift | Incident and working-hour datasets |

Shift filters are restricted to datasets containing 
shift-level information.

---

## Excel Analytics and Reporting Automation

A macro-enabled Excel workbook provides an additional 
operational reporting and validation interface.

The workbook retrieves data from PostgreSQL through ODBC 
and Power Query.

### Implemented Capabilities

- PostgreSQL database connectivity.
- Power Query data extraction and transformation.
- Column quality and distribution profiling.
- Incident-level data analysis.
- Dynamic executive KPI reporting.
- PivotTables and PivotCharts.
- Interactive slicers.
- Operational risk analysis.
- Cross-platform KPI reconciliation.
- One-click VBA report refresh.

### 1. Executive Summary

The executive summary contains dynamically linked KPI values 
retrieved from the Global_KPIs worksheet.

The summary includes:

- Total facilities.
- Total working hours.
- Total incidents.
- Recordable incidents.
- DART cases.
- Lost time injuries.
- Near misses.
- Lost workdays.
- TRIR.
- DART Rate.
- LTIFR.
- Severity Rate.
- Imputed exposure records.

![Excel Executive Summary](screenshots/Excel/06_excel_executive_summary.png)

### 2. Pivot Analysis

Excel PivotTables and PivotCharts support multidimensional 
analysis of safety incidents.

Interactive slicers allow users to explore incident patterns 
across geographical, temporal and operational dimensions.

![Excel Pivot Analysis](screenshots/Excel/07_excel_pivot_analysis.png)

### 3. Operational Risk Analysis

The operational risk worksheet supports spreadsheet-based 
analysis of operational safety performance.

This complements the interactive Power BI reporting environment.

### 4. VBA Reporting Automation

The Excel workbook includes a VBA-based refresh operation 
accessible through the Refresh Safety Report button.

The refresh functionality reduces the need to manually 
refresh individual reporting datasets.

The workbook is maintained in macro-enabled XLSM format.

### 5. Reporting Validation

Excel provides an additional interface for validating 
headline safety metrics against Power BI.

Both reporting environments retrieve data from the same 
PostgreSQL analytical environment.

Cross-platform agreement supports reporting consistency.

---

## Key Performance Indicators

### Lagging Safety Indicators

| KPI | Calculation |
|---|---|
| Total Incidents | Count of unique incident records |
| Recordable Incidents | Sum of recordable incident indicators |
| DART Cases | Sum of DART case indicators |
| Lost Time Injuries | Count of lost time incidents |
| Near Misses | Count of near-miss incidents |
| Lost Workdays | Sum of lost workdays |
| TRIR | Recordable Incidents × 200,000 / Working Hours |
| DART Rate | DART Cases × 200,000 / Working Hours |
| LTIFR | Lost Time Injuries × 1,000,000 / Working Hours |
| Severity Rate | Lost Workdays × 200,000 / Working Hours |

### Leading and Programme Indicators

| KPI | Calculation |
|---|---|
| Training Compliance | Completed Training / Total Assignments × 100 |
| Inspection Pass Rate | Passed Inspections / Total Inspections × 100 |
| Action Closure Rate | Closed Actions / Total Actions × 100 |
| Critical Unresolved Actions | Count of unresolved critical actions |
| Average Resolution Days | Average resolution duration of closed actions |

### Data Quality Indicators

| KPI | Calculation |
|---|---|
| Imputed Exposure Records | Count of exposure records flagged as imputed |
| Exposure Completeness | Original Exposure Records / Total Exposure Records × 100 |

### Metric Calculation Principles

Incident rates are calculated using aggregated incident 
counts and working-hour exposure rather than averaging 
individual facility rates.

For example:

```text
Overall TRIR =
(SUM(Recordable Incidents) × 200,000)
/
SUM(Working Hours)
```

This prevents facilities with different operational 
exposure levels from receiving inappropriate equal weighting.

Detailed metric definitions are available in the 
[KPI Dictionary](documentation/02_KPI_Dictionary.md).

---

## Key Analytical Findings

### Executive Performance Scorecard

| Indicator | Observed Value |
|---|---:|
| Total Facilities | 30 |
| Total Working Hours | 145,044,121.60 |
| Total Incidents | 10,616 |
| Recordable Incidents | 4,447 |
| DART Cases | 2,147 |
| Lost Time Injuries | 856 |
| Near Misses | 1,628 |
| Lost Workdays | 13,496 |
| TRIR | 6.13 |
| DART Rate | 2.96 |
| LTIFR | 5.90 |
| Severity Rate | 18.61 |
| Training Compliance | 86.09% |
| Inspection Pass Rate | 46.03% |
| Corrective Action Closure Rate | 76.75% |
| Critical Unresolved Actions | 171 |
| Average Resolution Days | 30.21 |
| Exposure Data Completeness | 99.90% |
| Imputed Exposure Records | 394 |

### Incident Severity Distribution

| Severity | Incident Count |
|---|---:|
| First Aid | 4,541 |
| Medical Treatment | 2,300 |
| Restricted Duty | 1,291 |
| Lost Time | 856 |
| Near Miss | 1,628 |
| **Total** | **10,616** |

### Business Insights

#### 1. Recordable Incident Share

Approximately 41.89% of reported incidents are classified 
as recordable incidents.

This demonstrates the importance of monitoring incident 
severity alongside overall incident volume.

#### 2. Operational Impact of Serious Incidents

Approximately 48.28% of recordable incidents qualify 
as DART cases.

The dataset also contains 13,496 lost workdays, highlighting 
the importance of monitoring operational disruption alongside 
incident frequency.

#### 3. Facility and Operational Risk

Exposure-adjusted metrics enable more meaningful facility 
comparisons than absolute incident counts.

Department and shift-level analysis provides additional 
visibility into localized operational risk patterns.

#### 4. Preventive Programme Coverage

Training compliance is 86.09%, leaving approximately 
13.91% of assignments incomplete at the reporting cutoff.

Incomplete assignments should be separated into overdue 
and not-yet-due categories before prioritizing interventions.

#### 5. Inspection Performance

53.97% of inspections did not meet the project's 
simulated compliance threshold.

Recurring inspection failures represent potential 
opportunities for targeted operational review.

#### 6. Corrective Action Backlog

171 critical corrective actions remain unresolved 
at the reporting cutoff.

These actions represent a proposed priority review 
opportunity within the simulated operational environment.

#### 7. Cohort Maturity and Reporting Bias

Recent training assignments and corrective actions may 
have insufficient time to complete before the reporting cutoff.

Consequently, lower completion rates in recent periods 
should not automatically be interpreted as deteriorating 
programme performance.

#### 8. Exposure Data Reliability

Original working-hour exposure completeness is 99.90%.

The remaining 394 exposure records were imputed and 
flagged to maintain transparency.

All findings are illustrative and derived from synthetic data.

---

## Business Recommendations

| Priority | Business Issue | Recommended Action |
|---|---|---|
| P1 | Critical unresolved corrective actions | Immediate review and priority-based escalation |
| P1 | Repeated inspection failures | Investigate findings and assign remediation |
| P2 | Elevated facility incident rates | Conduct targeted operational risk assessments |
| P2 | Overdue safety-critical training | Prioritize outstanding assignments |
| P2 | Lost time and restricted duty incidents | Review recurring contributing factors |
| P3 | Recent cohort reporting distortion | Introduce cohort-based completion metrics |
| P3 | Missing exposure records | Monitor completeness and imputation |
| P3 | Manual reporting dependencies | Extend refresh and monitoring automation |

### Intended Business Value

- Improved operational risk visibility.
- Consistent safety performance reporting.
- More meaningful facility benchmarking.
- Better prioritization of corrective actions.
- Improved preventive programme monitoring.
- Reduced dependence on repetitive manual reporting.
- Greater transparency of data quality limitations.
- Reusable analytical datasets.

These are intended business benefits rather than measured 
improvements in a live organizational environment.

Detailed findings and recommendations are available in the 
[Business Insights Report](documentation/05_Business_Insights.md).

---

## Data Quality and Validation

The project incorporates intentional source data quality 
issues to simulate realistic operational reporting challenges.

### Data Quality Treatment

| Data Quality Issue | Treatment |
|---|---|
| Duplicate incident records | Deduplication |
| Missing working hours | Imputation with tracking flags |
| Inconsistent incident categories | Category standardization |
| Missing root causes | Unknown classification |
| Future completion dates | Reporting cutoff validation |
| Reporting inconsistencies | Cross-platform KPI reconciliation |

### Validation Results

| Validation Indicator | Result |
|---|---:|
| Cleaned Incident Records | 10,616 |
| Unique Incident Identifiers | 10,616 |
| Total Exposure Records | 394,200 |
| Original Exposure Records | 393,806 |
| Imputed Exposure Records | 394 |
| Original Exposure Completeness | 99.90% |
| Unknown Root Cause Records | 212 |

### Cross-Platform KPI Reconciliation

Headline safety metrics were compared across the Power BI 
and Excel reporting environments.

| KPI | Power BI | Excel |
|---|---:|---:|
| Total Incidents | 10,616 | 10,616 |
| Total Facilities | 30 | 30 |
| TRIR | 6.13 | 6.13 |
| DART Rate | 2.96 | 2.96 |
| LTIFR | 5.90 | 5.90 |
| Imputed Exposure Records | 394 | 394 |

Headline metrics matched at the displayed reporting precision.

### Quality and Audit Outputs

The reports directory contains supporting artifacts including:

- Column quality profiling reports.
- Source data quality reports.
- Data quality summaries.
- ETL audit logs.
- ETL quality reports.
- ETL reconciliation reports.

Cross-platform agreement demonstrates reporting consistency, 
not independent verification of real-world data accuracy.

Further details are available in the 
[Data Quality and Validation Report](documentation/04_Data_Quality_and_Validation.md).

---

## Business Analysis Documentation

The project includes six structured documents covering 
the business and technical development lifecycle.

| Document | Description |
|---|---|
| [01. Business Requirements](documentation/01_Business_Requirements.md) | Business objectives, stakeholder needs, functional requirements, scope and acceptance criteria |
| [02. KPI Dictionary](documentation/02_KPI_Dictionary.md) | Metric definitions, formulas, aggregation rules and governance |
| [03. Technical Architecture](documentation/03_Technical_Architecture.md) | System architecture, ETL, SQL and dimensional modelling |
| [04. Data Quality and Validation](documentation/04_Data_Quality_and_Validation.md) | Data quality controls, transformation and reconciliation |
| [05. Business Insights](documentation/05_Business_Insights.md) | Analytical findings, business recommendations and action priorities |
| [06. BI Development Roadmap](documentation/06_BI_Development_Roadmap.md) | Prioritized short-term and long-term development planning |

The documentation demonstrates the translation of 
hypothetical business requirements into technical 
deliverables and analytical decision support.

---

## BI Development Roadmap

The current implementation establishes a foundational 
business intelligence environment.

Future development is prioritized according to business 
value, technical complexity and operational requirements.

| Phase | Timeline | Focus |
|---|---|---|
| Phase 1 | Completed | Foundational BI implementation |
| Phase 2 | Months 1–2 | Reliability and reporting improvements |
| Phase 3 | Months 3–4 | Automation and programme monitoring |
| Phase 4 | Months 5–6 | Operational integration and scalability |
| Phase 5 | Months 7–12 | Enterprise deployment and advanced analytics |

### Proposed Future Enhancements

- Automated data quality and KPI regression testing.
- Scheduled ETL execution.
- Incremental data loading.
- Historical programme status snapshots.
- Cohort-based performance analysis.
- Corrective action ageing.
- Cross-functional operational data integration.
- Database performance benchmarking.
- Centralized enterprise BI deployment.
- Role-based reporting access.
- Statistical anomaly detection.
- Configurable operational risk alerts.

These enhancements are proposed capabilities and are 
not implemented in the current release.

See the 
[BI Development Roadmap](documentation/06_BI_Development_Roadmap.md) 
for detailed priorities, dependencies and success criteria.

---

## Repository Structure

```text
workplace-safety-intelligence/
|
|-- data/
|   |-- raw/
|   |-- processed/
|
|-- etl/
|   |-- 01_generate_data.py
|   |-- 02_profile_data.py
|   |-- 03_transform_load.py
|   |-- db_connection.py
|
|-- sql/
|   |-- Database schema scripts
|   |-- Warehouse constraint scripts
|   |-- Warehouse relationship scripts
|   |-- Date dimension scripts
|   |-- Database indexing scripts
|   |-- KPI and analytical view scripts
|
|-- dashboards/
|   |-- powerbi/
|   |-- excel/
|
|-- reports/
|   |-- Data quality reports
|   |-- ETL audit logs
|   |-- Reconciliation reports
|
|-- documentation/
|   |-- 01_Business_Requirements.md
|   |-- 02_KPI_Dictionary.md
|   |-- 03_Technical_Architecture.md
|   |-- 04_Data_Quality_and_Validation.md
|   |-- 05_Business_Insights.md
|   |-- 06_BI_Development_Roadmap.md
|
|-- screenshots/
|   |-- Excel/
|   |-- Power BI/
|
|-- .gitignore
|-- README.md
```

---

## Local Setup and Reproduction

### Prerequisites

- Python
- PostgreSQL
- Power BI Desktop
- Microsoft Excel with VBA support
- PostgreSQL ODBC driver
- Git

### 1. Create a Python Virtual Environment

```powershell
python -m venv .venv
```

Activate the virtual environment on Windows:

```powershell
.\.venv\Scripts\Activate.ps1
```

### 2. Install Python Dependencies

```powershell
pip install pandas numpy sqlalchemy psycopg2-binary openpyxl faker python-dotenv
```

### 3. Configure PostgreSQL

Create a local PostgreSQL database and configure the 
database connection environment variables according to 
the connection script.

Database credentials must be stored locally and must 
not be committed to version control.

### 4. Generate Synthetic Data

From the project root directory, execute:

```powershell
python etl/01_generate_data.py
```

### 5. Profile Source Data

```powershell
python etl/02_profile_data.py
```

Review the generated data quality reports before 
proceeding with analytical processing.

### 6. Initialize the Database and Execute ETL

Execute the database initialization SQL scripts and 
ETL pipeline in their required dependency order.

The ETL script is located at:

```text
etl/03_transform_load.py
```

The database scripts are located in the SQL directory.

### 7. Create Analytical Views

Execute the relevant SQL analytical view scripts after 
the required warehouse tables have been populated.

### 8. Configure Power BI

- Open the Power BI report file.
- Update the PostgreSQL data source settings.
- Configure local database credentials.
- Refresh the semantic model.
- Verify headline safety KPIs.

### 9. Configure Excel

- Install the appropriate PostgreSQL ODBC driver.
- Configure a local ODBC data source.
- Open the macro-enabled Excel workbook.
- Update the Power Query connection settings.
- Enable macros only after reviewing and trusting the code.
- Execute the Refresh Safety Report operation.
- Verify headline KPI consistency.

Database names, credentials and ODBC connection settings 
must be configured for the local environment.

---

## Skills Demonstrated

### Business Analysis

- Business problem identification.
- Business requirements definition.
- Stakeholder requirement identification.
- Functional and non-functional requirements.
- KPI and metric standardization.
- Acceptance criteria definition.
- Operational performance analysis.
- Business insights and recommendations.
- Requirements prioritization.
- BI roadmap development.

### Data Analytics

- SQL joins and aggregations.
- Conditional metric calculations.
- Data profiling and transformation.
- Exploratory data analysis.
- Exposure-adjusted metric calculation.
- Trend analysis.
- Operational risk benchmarking.
- Data quality assessment.
- Reporting reconciliation.

### Data Engineering

- Python-based ETL development.
- Synthetic data generation.
- Relational database design.
- Database schema organization.
- Dimensional data modelling.
- Data transformation.
- Data quality handling.
- Analytical view development.
- Database connectivity.

### Business Intelligence

- Power BI dashboard development.
- Semantic modelling.
- DAX calculations.
- Time intelligence.
- Interactive reporting.
- Shared dimensional filtering.
- Operational KPI monitoring.
- Business-oriented data visualization.

### Advanced Excel

- Power Query.
- ODBC database connectivity.
- PivotTables.
- PivotCharts.
- Interactive slicers.
- Dynamic worksheet formulas.
- Data profiling.
- KPI validation.
- VBA reporting automation.

---

## Limitations and Disclaimer

This is an independent business intelligence portfolio 
project developed using synthetic operational data.

Stakeholder requirements represent a hypothetical 
business environment.

Observed patterns reflect simulated operational conditions 
and assumptions used during data generation.

The project does not establish causal relationships or 
represent the actual safety performance of any organization.

No external industry safety benchmark has been applied.

No confidential organizational or employee data is used.

The solution operates in a local development environment.

Production deployment, scheduled automation, enterprise 
security controls and live operational integration are 
outside the current implementation.

Business recommendations and proposed future enhancements 
are illustrative and have not been evaluated in a live 
organizational environment.

---

