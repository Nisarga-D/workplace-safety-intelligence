
# Technical Architecture and System Design

## Workplace Safety Performance & Risk Intelligence

**Version:** 1.0  
**Architecture:** End-to-End Business Intelligence Solution  
**Environment:** Local Development  
**Data Source:** Synthetic Operational Data  

---

## 1. Architecture Overview

The solution implements a layered business intelligence architecture 
that separates data generation, ingestion, transformation, storage, 
analytical processing and business reporting.

The architecture is designed to provide consistent, reusable and 
validated analytical datasets across multiple reporting platforms.

## 2. End-to-End Data Flow

```mermaid
flowchart TD
    A[Synthetic Operational Data] --> B[Raw CSV Files]
    B --> C[Python Data Profiling]
    C --> D[Python ETL Pipeline]
    D --> E[PostgreSQL Staging Layer]
    E --> F[PostgreSQL Data Warehouse]
    F --> G[SQL Analytical Views]
    F --> H[Power BI Semantic Model]
    G --> I[Excel Power Query]
    F --> I
    H --> J[DAX Measures]
    J --> K[Interactive Power BI Dashboards]
    I --> L[PivotTables and PivotCharts]
    L --> M[VBA Refresh Automation]
    C --> N[Data Quality Reports]
    D --> N
    K --> O[Cross-Platform KPI Validation]
    M --> O
    O --> P[Business Insights and Decision Support]
```

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Synthetic data generation and ETL processing |
| Pandas | Data profiling, cleaning and transformation |
| NumPy | Numerical processing and synthetic data generation |
| SQLAlchemy | Python database connectivity |
| PostgreSQL | Relational data storage and analytical processing |
| SQL | Schema design, transformation, aggregation and analytical views |
| Power BI Desktop | Interactive business intelligence reporting |
| DAX | Calculated measures and analytical metrics |
| Excel | Operational reporting and independent KPI validation |
| Power Query | Data extraction and transformation |
| ODBC | Excel connectivity to PostgreSQL |
| VBA | Report refresh automation |
| VS Code | Development environment |
| Git | Source code version control |

## 4. Data Source Layer

The solution uses eight synthetic operational datasets.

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

### Operational Coverage

- 30 facilities.
- Six countries.
- Six operational departments.
- Three working shifts.
- 730 reporting days.
- 394,200 working-hour records.
- 10,616 cleaned incident records.
- 25,000 training assignments.
- 6,000 inspections.
- 8,000 corrective actions.

The five operational fact datasets contain approximately 
443,816 records in total.

All datasets are synthetic and do not contain confidential 
organizational or employee information.

## 5. ETL Architecture

ETL stands for Extract, Transform and Load.

The pipeline converts raw operational datasets into structured 
and analysis-ready relational tables.

### 5.1 Extraction

- Read operational CSV datasets.
- Identify expected source columns.
- Inspect source data types.
- Profile missing values and duplicate records.
- Assess category distributions and data completeness.

### 5.2 Transformation

- Remove duplicate incident records.
- Standardize inconsistent categorical values.
- Handle missing working-hour exposure.
- Flag imputed exposure records.
- Replace missing root cause values with Unknown.
- Standardize date fields.
- Apply reporting cutoff rules.
- Derive reporting statuses for training and corrective actions.
- Prepare processed datasets for analytical storage.

### 5.3 Loading

- Connect to PostgreSQL through Python.
- Maintain separate staging and warehouse schemas.
- Load structured operational datasets.
- Apply relational integrity requirements.
- Produce ETL audit and reconciliation outputs.

### 5.4 ETL Scripts

| Script | Responsibility |
|---|---|
| 01_generate_data.py | Generate synthetic operational datasets |
| 02_profile_data.py | Profile source data and identify quality issues |
| 03_transform_load.py | Transform and load operational datasets |
| db_connection.py | Manage PostgreSQL database connectivity |

## 6. PostgreSQL Database Architecture

The database is organized into three logical schemas.

### 6.1 Staging Schema

Purpose:

- Preserve source-oriented operational datasets.
- Separate incoming data from analytical reporting structures.
- Support inspection and reconciliation of source records.

### 6.2 Warehouse Schema

Purpose:

- Maintain structured dimension and fact tables.
- Establish consistent identifiers and relationships.
- Provide reusable operational datasets.
- Support analytical queries and BI semantic modelling.

### 6.3 Analytics Schema

Purpose:

- Provide business-oriented SQL views.
- Centralize analytical aggregation logic.
- Standardize reporting metrics.
- Support reusable datasets for Excel and other reporting tools.

## 7. Dimensional Data Model

The warehouse follows a dimensional modelling approach with 
shared dimensions across multiple operational fact tables.

This structure is commonly described as a fact constellation 
or galaxy schema.

### 7.1 Dimension Tables

| Dimension | Purpose |
|---|---|
| DimDate | Calendar and reporting period attributes |
| DimFacility | Facility, city, country and facility type |
| DimDepartment | Operational department attributes |
| DimShift | Working shift attributes |

### 7.2 Fact Tables

| Fact Table | Grain |
|---|---|
| FactWorkHours | One record per date, facility, department and shift |
| FactIncidents | One record per unique safety incident |
| FactTraining | One record per training assignment |
| FactInspections | One record per safety inspection |
| FactCorrectiveActions | One record per corrective action |

### 7.3 Relationship Design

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

The Power BI model contains:

- Four dimension tables.
- Five operational fact tables.
- Seventeen active relationships.
- A dedicated SafetyMeasures table for DAX measures.

Relationships follow a one-to-many structure with single-direction 
filter propagation from dimensions to fact tables.

### 7.4 Date Relationships

| Fact Table | Primary Reporting Date |
|---|---|
| FactWorkHours | work_date |
| FactIncidents | incident_date |
| FactTraining | assigned_date |
| FactInspections | inspection_date |
| FactCorrectiveActions | created_date |

Training and corrective action metrics use reporting statuses 
evaluated against the defined reporting cutoff.

### 7.5 Prevention of Double Counting

Working-hour records and incident records have different 
levels of granularity.

Directly joining these fact tables without appropriate 
aggregation could duplicate working-hour exposure and distort 
incident rates.

The analytical design uses shared dimensions and separate 
fact-level aggregations to calculate exposure-adjusted metrics.

## 8. SQL Analytical Layer

The analytics schema exposes reusable reporting views.

| Analytical View | Business Purpose |
|---|---|
| vw_global_safety_kpis | Consolidated safety performance metrics |
| vw_daily_safety | Daily safety performance analysis |
| vw_monthly_safety | Monthly safety metric aggregation |
| vw_monthly_trends | Historical performance trends |
| vw_facility_performance | Facility benchmarking |
| vw_department_shift_risk | Department and shift risk analysis |
| vw_training_compliance | Training completion monitoring |
| vw_training_detail | Detailed training reporting |
| vw_inspection_performance | Inspection performance monitoring |
| vw_corrective_action_performance | Corrective action metrics |
| vw_corrective_action_detail | Detailed corrective action tracking |
| vw_reporting_period | Reporting period and cutoff information |

### SQL Capabilities

The analytical architecture supports:

- Relational joins.
- Grouped aggregations.
- Conditional metric calculations.
- Exposure-normalized incident rates.
- Temporal analysis.
- Facility-level comparisons.
- Reusable analytical views.
- Database indexing.

## 9. Power BI Architecture

### 9.1 Semantic Model

The Power BI semantic model provides a centralized reporting 
structure using shared dimensions and operational fact tables.

The model supports:

- One-to-many relationships.
- Single-direction filtering.
- Shared reporting dimensions.
- Centralized DAX measures.
- Context-sensitive KPI calculations.
- Time-based performance analysis.

### 9.2 DAX Calculation Layer

Representative calculations include:

- Total incidents and recordable incidents.
- Total working hours.
- TRIR.
- DART Rate.
- LTIFR.
- Rolling three-month TRIR.
- Previous month and previous year TRIR.
- Facility risk ranking.
- Training compliance.
- Inspection pass rate.
- Corrective action closure rate.
- Exposure data completeness.

Rate calculations use aggregated numerators and denominators 
rather than averages of individual subgroup rates.

### 9.3 Reporting Layer

Four analytical dashboard pages provide business-facing insights.

| Dashboard | Analytical Purpose |
|---|---|
| Executive Safety Overview | Consolidated safety performance |
| Facility and Operational Risk | Facility benchmarking and risk identification |
| Incident and Root Cause Analysis | Incident patterns and severity analysis |
| Safety Programme Monitoring | Preventive and corrective programme performance |

A separate KPI validation page supports reporting verification.

### 9.4 Interactive Reporting

Applicable dashboards support filtering by:

- Year.
- Country.
- Facility.
- Department.
- Shift.

Shift-level filtering is restricted to operational datasets 
containing shift information.

## 10. Excel Reporting Architecture

Excel provides an alternative analytical interface connected 
to the PostgreSQL database.

### 10.1 Data Connectivity

PostgreSQL data is retrieved through an ODBC connection.

Power Query imports selected analytical views and operational 
warehouse data into the Excel reporting environment.

### 10.2 Power Query Processing

Power Query supports:

- Database extraction.
- Data profiling.
- Data type inspection.
- Query organization.
- Related dimension expansion.
- Preparation of reporting datasets.

### 10.3 Analytical Reporting

The Excel workbook includes:

- Operational KPI datasets.
- Incident-level reporting.
- Facility performance analysis.
- PivotTables.
- PivotCharts.
- Interactive slicers.
- Data validation and reconciliation.

### 10.4 VBA Automation

A VBA macro named RefreshSafetyReport provides a centralized 
report refresh operation.

The macro is accessible through a worksheet button, allowing 
users to initiate refresh without opening the VBA editor.

The workbook is maintained in macro-enabled XLSM format.

## 11. Data Quality and Validation Architecture

Data quality controls are implemented across the data processing 
and reporting workflow.

| Validation Area | Purpose |
|---|---|
| Missing Value Profiling | Identify incomplete source records |
| Duplicate Detection | Prevent inflated incident counts |
| Category Standardization | Maintain consistent analytical categories |
| Exposure Imputation | Handle missing working-hour values |
| Reporting Cutoff | Maintain temporal consistency |
| Relational Integrity | Preserve valid dimensional mappings |
| ETL Reconciliation | Compare processing inputs and outputs |
| KPI Reconciliation | Compare headline metrics across reporting tools |

### Generated Quality Outputs

- Column quality profiling reports.
- Source data quality reports.
- Data quality summaries.
- ETL audit logs.
- ETL quality reports.
- ETL reconciliation reports.

## 12. Cross-Platform Reporting Validation

Power BI and Excel were compared using the same reporting scope.

| Metric | Reporting Value |
|---|---:|
| Total Incidents | 10,616 |
| Total Facilities | 30 |
| TRIR | 6.13 |
| DART Rate | 2.96 |
| LTIFR | 5.90 |
| Imputed Exposure Records | 394 |
| Exposure Data Completeness | 99.90% |

The headline KPI values matched across both reporting 
environments at the displayed reporting precision.

## 13. Security and Configuration

The project uses local database connectivity.

Configuration and security principles include:

- Store database credentials in environment configuration.
- Exclude sensitive configuration files from version control.
- Exclude local virtual environments from the repository.
- Avoid storing personal or confidential operational information.
- Separate database connectivity logic from ETL scripts.

Production deployment would require additional controls, including:

- Role-based database access.
- Secure credential management.
- Encrypted network connections.
- Audit logging.
- Backup and recovery procedures.
- Access-controlled reporting environments.

These production controls are outside the current project scope.

## 14. Repository Organization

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
|   |-- Warehouse relationship scripts
|   |-- Date dimension scripts
|   |-- Database indexing scripts
|   |-- Analytical view scripts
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
|   |-- Business Requirements
|   |-- KPI Dictionary
|   |-- Technical Architecture
|   |-- Data Quality and Validation
|   |-- Business Insights
|   |-- BI Development Roadmap
|
|-- .gitignore
|-- requirements.txt
|-- README.md
```

This represents the intended final repository structure.

## 15. Architectural Design Decisions

| Decision | Rationale |
|---|---|
| PostgreSQL relational storage | Structured and reusable operational data |
| Separate database schemas | Separation of ingestion, storage and analytics |
| Python ETL | Repeatable data processing and validation |
| Shared dimensions | Consistent filtering across operational datasets |
| Separate fact tables | Preserve appropriate data granularity |
| SQL analytical views | Reusable business-oriented reporting datasets |
| Centralized DAX measures | Consistent Power BI metric calculations |
| Excel reporting | Accessible operational analysis and validation |
| VBA automation | Reduce repetitive manual refresh operations |
| Synthetic datasets | Enable realistic demonstrations without confidential data |

## 16. Scalability and Future Enhancements

The architecture can be extended to support:

- Incremental data loading.
- Scheduled ETL execution.
- Automated data quality alerts.
- Centralized enterprise reporting.
- Historical programme status snapshots.
- Additional operational data sources.
- Cloud-based data warehouse deployment.
- Role-based reporting access.
- Automated performance monitoring.

These capabilities represent future development opportunities 
and are not claimed as implemented features.

## 17. Technical Limitations

- The solution operates in a local development environment.
- Data is synthetically generated.
- Data refresh is manually initiated.
- No production cloud infrastructure is implemented.
- No enterprise-level security testing has been performed.
- No real-time streaming architecture is implemented.
- Programme completion metrics are affected by cohort maturity.
- Reported root causes do not establish causal relationships.
- Excel connectivity requires a configured PostgreSQL ODBC driver.
- Independent reproduction requires local database configuration.

---

This architecture demonstrates an end-to-end business intelligence 
workflow integrating data engineering, analytical modelling, 
business reporting and operational decision support.
