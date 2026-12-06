
# Data Quality and Validation Report

## Workplace Safety Performance & Risk Intelligence

**Version:** 1.0
**Reporting Period:** 01 January 2024 – 30 December 2025
**Data Source:** Synthetic Operational Data

---

## 1. Objective

The objective of this document is to describe the data quality 
controls, transformation procedures, validation methods and 
reporting reconciliation implemented within the business 
intelligence solution.

The validation framework aims to ensure:

- Data accuracy.
- Data completeness.
- Data consistency.
- Record uniqueness.
- Relational integrity.
- Reporting reliability.
- Metric reproducibility.
- Traceability of data transformations.

## 2. Data Quality Framework

The project evaluates data quality across six dimensions.

| Dimension | Description |
|---|---|
| Completeness | Availability of required data values |
| Uniqueness | Absence of unintended duplicate records |
| Validity | Compliance with expected formats and business rules |
| Consistency | Standardized values across datasets |
| Integrity | Valid relationships between operational entities |
| Accuracy | Agreement between calculated and reconciled metrics |

Because the source data is synthetic, accuracy refers to internal 
consistency and calculation correctness rather than verification 
against real-world workplace events.

## 3. Source Data Profiling

Python-based profiling was performed before transformation 
and analytical processing.

The profiling process examined:

- Dataset dimensions.
- Column data types.
- Missing values.
- Duplicate records.
- Unique value counts.
- Categorical distributions.
- Numerical distributions.
- Potential data quality issues.

Data profiling outputs were retained in the reports directory 
to support transparency and reproducibility.

## 4. Identified Data Quality Issues

The synthetic datasets intentionally included selected 
data quality problems to simulate operational reporting challenges.

| Issue | Potential Business Impact | Resolution |
|---|---|---|
| Duplicate incident records | Inflated incident counts and rates | Duplicate removal |
| Missing working hours | Incorrect exposure-adjusted safety rates | Exposure imputation |
| Inconsistent incident categories | Fragmented reporting categories | Category standardization |
| Missing root causes | Incomplete incident analysis | Assign Unknown category |
| Future completion dates | Overstated programme completion | Reporting cutoff rules |
| Inconsistent reporting statuses | Misleading compliance metrics | Status derivation |

## 5. Data Cleaning and Transformation

### 5.1 Duplicate Incident Records

Duplicate incident records were removed during ETL processing.

The cleaned incident dataset contains:

- 10,616 incident records.
- 10,616 distinct incident identifiers.
- No duplicate incident identifiers in the validated dataset.

Removing duplicate records prevents inflation of incident 
counts, recordable incidents and exposure-adjusted rates.

### 5.2 Categorical Standardization

Incident category values were standardized to prevent 
inconsistent capitalization and whitespace from creating 
multiple analytical categories.

The final incident categories include:

- Musculoskeletal Injury.
- Manual Handling.
- Slip or Fall.
- Near Miss.
- Cut or Abrasion.
- Equipment Contact.

### 5.3 Missing Root Cause Values

Missing root cause values were assigned to the Unknown category.

This approach preserves incident records while maintaining 
transparency regarding unavailable information.

A total of 212 incidents were classified under Unknown root cause.

Unknown values were not assigned to a specific cause without 
supporting evidence.

### 5.4 Missing Exposure Records

Working-hour exposure is a critical denominator for 
workplace safety performance calculations.

Missing exposure values were handled through imputation 
rather than replacing them with zero.

Imputed records were flagged to distinguish estimated 
exposure from originally available exposure.

| Metric | Value |
|---|---:|
| Total Exposure Records | 394,200 |
| Imputed Exposure Records | 394 |
| Originally Available Exposure Records | 393,806 |
| Original Exposure Data Completeness | 99.90% |
| Exposure Imputation Percentage | 0.10% |

Imputation introduces estimation uncertainty and should 
remain visible to report consumers.

### 5.5 Reporting Cutoff

The reporting period ends on 30 December 2025.

Training completions and corrective action closures occurring 
after the reporting cutoff are not treated as completed 
within the reporting period.

This prevents future information from influencing historical 
reporting results.

## 6. Business Rule Validation

The following business rules define the expected behaviour 
of the analytical datasets.

### 6.1 Incident Rules

- Incident identifiers must be unique.
- Incident dates must fall within the reporting period.
- Facility identifiers must reference valid facilities.
- Department identifiers must reference valid departments.
- Shift identifiers must reference valid shifts.
- Recordable indicators must contain valid binary values.
- DART indicators must contain valid binary values.
- DART cases must also qualify as recordable incidents.
- Lost workdays must not contain negative values.
- Near misses must not be classified as recordable injuries.

### 6.2 Working-Hour Rules

- Working-hour exposure must be positive.
- Employee counts must be positive.
- Each date, facility, department and shift combination 
  must be unique.
- Missing exposure must be handled transparently.
- Imputed exposure must remain identifiable.

### 6.3 Training Rules

- Training identifiers must be unique.
- Completion dates must not precede assignment dates.
- Reporting statuses must respect the reporting cutoff.
- Training compliance must use a consistent denominator.

### 6.4 Inspection Rules

- Inspection identifiers must be unique.
- Compliance scores must remain within the expected range.
- Inspection outcomes must follow the defined scoring rules.

### 6.5 Corrective Action Rules

- Corrective action identifiers must be unique.
- Corrective actions must reference valid inspections.
- Closure dates must not precede creation dates.
- Resolution durations must not be negative.
- Reporting statuses must respect the reporting cutoff.

These rules represent validation requirements. Individual 
test execution results should be reviewed in the ETL 
quality and reconciliation outputs.

## 7. Relational Integrity

The PostgreSQL warehouse uses shared operational dimensions 
to maintain consistent analytical relationships.

The principal dimensions are:

- Date.
- Facility.
- Department.
- Shift.

Fact-level relationships support consistent filtering and 
aggregation across operational reporting datasets.

The dimensional design also reduces the risk of inconsistent 
geographical, departmental and temporal classifications.

## 8. Record Count Reconciliation

The cleaned operational datasets contain the following 
record volumes.

| Operational Dataset | Record Count |
|---|---:|
| Working Hours | 394,200 |
| Safety Incidents | 10,616 |
| Training Assignments | 25,000 |
| Inspections | 6,000 |
| Corrective Actions | 8,000 |
| Total Operational Fact Records | 443,816 |

Dimension records are excluded from the total operational 
fact record count.

ETL reconciliation outputs support comparisons between 
source, processed and loaded datasets.

## 9. Incident Severity Reconciliation

The incident severity distribution was independently 
reviewed through Excel PivotTable analysis.

| Severity | Incident Count |
|---|---:|
| First Aid | 4,541 |
| Medical Treatment | 2,300 |
| Restricted Duty | 1,291 |
| Lost Time | 856 |
| Near Miss | 1,628 |
| Total | 10,616 |

### Derived Metric Validation

Recordable Incidents:

2,300 + 1,291 + 856 = 4,447

DART Cases:

1,291 + 856 = 2,147

Non-recordable Incidents:

4,541 + 1,628 = 6,169

Total Incident Reconciliation:

4,447 + 6,169 = 10,616

The severity distribution reconciles with the total 
incident population.

## 10. Cross-Platform KPI Validation

Headline safety metrics were compared across the 
Power BI and Excel reporting environments.

Both reporting tools use data originating from the 
same PostgreSQL analytical environment.

| KPI | Reconciled Value |
|---|---:|
| Total Incidents | 10,616 |
| Recordable Incidents | 4,447 |
| DART Cases | 2,147 |
| Near Misses | 1,628 |
| Lost Time Injuries | 856 |
| Total Facilities | 30 |
| TRIR | 6.13 |
| DART Rate | 2.96 |
| LTIFR | 5.90 |
| Exposure Data Completeness | 99.90% |
| Imputed Exposure Records | 394 |

Rate-based metrics are displayed at two decimal places.

Cross-platform agreement provides evidence of reporting 
consistency but does not independently establish the 
accuracy of the underlying synthetic data.

## 11. Excel-Based Validation

Excel provides an additional analytical and validation 
interface connected to PostgreSQL through ODBC.

The validation workflow includes:

- Importing analytical datasets using Power Query.
- Reviewing column quality.
- Inspecting column distributions.
- Reviewing column profiles across the entire dataset.
- Creating PivotTables.
- Comparing incident counts by country and severity.
- Applying interactive slicers.
- Reconciling headline metrics against Power BI.

The incident dataset profiling confirmed:

- 10,616 incident records.
- 10,616 distinct incident identifiers.
- 730 distinct incident dates.
- 30 distinct facility identifiers.
- Six distinct department identifiers.
- Three distinct shift identifiers.

## 12. Power BI Reporting Validation

A dedicated KPI Validation page was created to support 
verification of analytical measures.

The reporting validation process covers:

- Incident counts.
- Facility counts.
- Exposure completeness.
- Imputed exposure counts.
- Training assignment counts.
- Inspection counts.
- Corrective action counts.
- Monthly safety trends.
- Rolling safety performance calculations.

Interactive filters support additional checks across 
countries, facilities, departments and reporting years.

## 13. ETL Audit and Quality Outputs

The project retains data quality and reconciliation 
outputs within the reports directory.

These outputs include:

- Column quality profiling reports.
- Source data quality reports.
- Data quality summaries.
- ETL audit logs.
- ETL quality reports.
- ETL reconciliation reports.

These artifacts provide supporting evidence for 
data processing and validation activities.

## 14. Report Refresh Validation

The Excel reporting workbook includes a VBA-based 
refresh operation.

The refresh functionality was executed successfully 
during local testing.

The refresh operation supports repeatable retrieval 
of reporting data without manually refreshing each 
individual worksheet.

Production use would require additional refresh 
failure detection and monitoring.

## 15. Data Quality Risks and Limitations

| Risk | Mitigation or Reporting Consideration |
|---|---|
| Synthetic data | Clearly disclose the data source |
| Imputed exposure | Retain imputation flags and completeness metrics |
| Missing root causes | Preserve Unknown classification |
| Duplicate incidents | Apply deduplication and uniqueness checks |
| Incomplete reporting periods | Apply explicit reporting cutoff |
| Different fact table grains | Aggregate numerators and denominators separately |
| Reporting filter differences | Reconcile metrics under equivalent filters |
| Recent programme assignments | Consider cohort maturity when interpreting completion rates |
| Manual refresh | Document refresh procedures |
| Shared underlying data | Recognize that cross-platform agreement is not independent source validation |

## 16. Future Data Quality Improvements

Recommended enhancements include:

- Automated schema validation.
- Automated business rule testing.
- Configurable data quality thresholds.
- Incremental data reconciliation.
- Historical data quality monitoring.
- Automated exception alerts.
- Data lineage tracking.
- Refresh failure logging.
- Automated SQL and DAX metric comparison.
- Formal data quality ownership and escalation procedures.

These enhancements represent future development 
opportunities rather than implemented capabilities.

## 17. Conclusion

The project incorporates source profiling, data cleaning, 
exposure imputation, dimensional modelling, reconciliation 
and cross-platform reporting validation.

The resulting analytical environment supports consistent 
workplace safety performance reporting while retaining 
visibility into data quality limitations.

The validation approach demonstrates the importance of 
reliable data foundations in business intelligence and 
operational decision support.
