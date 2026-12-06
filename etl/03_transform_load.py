
from pathlib import Path
import pandas as pd
import numpy as np
from sqlalchemy import text
from db_connection import get_engine

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
PROCESSED = ROOT / "data" / "processed"
REPORTS = ROOT / "reports"

PROCESSED.mkdir(parents=True, exist_ok=True)
REPORTS.mkdir(parents=True, exist_ok=True)

engine = get_engine()

audit = []

def log_issue(dataset, issue, affected, treatment):
    audit.append({
        "dataset": dataset,
        "issue": issue,
        "affected_records": int(affected),
        "treatment": treatment
    })


# ==========================================
# 1. EXTRACT
# ==========================================

print("\nWHS ETL PIPELINE")
print("=" * 65)

raw_data = {
    file.stem: pd.read_csv(file)
    for file in sorted(RAW.glob("*.csv"))
}

data = {
    name: df.copy()
    for name, df in raw_data.items()
}

print(f"Datasets extracted: {len(data)}")

print(
    "Raw records:",
    f"{sum(len(df) for df in data.values()):,}"
)


# ==========================================
# 2. TRANSFORM INCIDENTS
# ==========================================

incidents = data["incidents"]

duplicates = incidents.duplicated().sum()

incidents = incidents.drop_duplicates().copy()

log_issue(
    "incidents",
    "Exact duplicate records",
    duplicates,
    "Removed"
)

missing_causes = incidents["root_cause"].isna().sum()

incidents["root_cause"] = (
    incidents["root_cause"]
    .fillna("Unknown")
)

log_issue(
    "incidents",
    "Missing root cause",
    missing_causes,
    "Categorised as Unknown"
)

incident_mapping = {
    "slip or fall": "Slip or Fall",
    "musculoskeletal injury": "Musculoskeletal Injury",
    "equipment contact": "Equipment Contact",
    "manual handling": "Manual Handling",
    "cut or abrasion": "Cut or Abrasion",
    "near miss": "Near Miss"
}

original_types = incidents["incident_type"].copy()

incidents["incident_type"] = (
    incidents["incident_type"]
    .str.strip()
    .str.lower()
    .map(incident_mapping)
)

assert incidents["incident_type"].notna().all(), (
    "Unrecognised incident category"
)

format_changes = (
    original_types != incidents["incident_type"]
).sum()

log_issue(
    "incidents",
    "Inconsistent incident formatting",
    format_changes,
    "Standardised categorical values"
)

incidents["incident_date"] = pd.to_datetime(
    incidents["incident_date"]
)

data["incidents"] = incidents

print("Incident transformation complete")


# ==========================================
# 3. TRANSFORM WORK HOURS
# ==========================================

hours = data["work_hours"]

hours["work_date"] = pd.to_datetime(
    hours["work_date"]
)

hours["hours_imputed"] = (
    hours["hours_worked"].isna()
)

missing_hours = hours["hours_imputed"].sum()

hours["month"] = hours["work_date"].dt.month

hours["hours_per_employee"] = (
    hours["hours_worked"]
    / hours["employee_count"]
)

group_median = hours.groupby([
    "facility_id",
    "department_id",
    "shift_id",
    "month"
])["hours_per_employee"].transform("median")

global_median = hours[
    "hours_per_employee"
].median()

estimated_ratio = group_median.fillna(
    global_median
)

mask = hours["hours_imputed"]

hours.loc[mask, "hours_worked"] = (
    hours.loc[mask, "employee_count"]
    * estimated_ratio.loc[mask]
).round(2)

hours = hours.drop(
    columns=["hours_per_employee", "month"]
)

log_issue(
    "work_hours",
    "Missing working hours",
    missing_hours,
    "Group median hours per employee imputation"
)

data["work_hours"] = hours

print("Work hours transformation complete")


# ==========================================
# 4. TRANSFORM DATE COLUMNS
# ==========================================

date_columns = {
    "training": [
        "assigned_date",
        "completion_date"
    ],
    "inspections": [
        "inspection_date"
    ],
    "corrective_actions": [
        "created_date",
        "due_date",
        "closed_date"
    ]
}

for name, columns in date_columns.items():

    for column in columns:

        data[name][column] = pd.to_datetime(
            data[name][column]
        )


# ==========================================
# 5. BUSINESS RULE VALIDATION
# ==========================================

print("\nRunning business rule validations...")

training = data["training"]
actions = data["corrective_actions"]
inspections = data["inspections"]

assert (
    training["status"].eq("Completed")
    == training["completion_date"].notna()
).all(), "Invalid training completion status"

assert (
    actions["status"].eq("Closed")
    == actions["closed_date"].notna()
).all(), "Invalid corrective action status"

completed = training["completion_date"].notna()

assert (
    training.loc[completed, "completion_date"]
    >= training.loc[completed, "assigned_date"]
).all(), "Invalid training dates"

closed = actions["closed_date"].notna()

assert (
    actions.loc[closed, "closed_date"]
    >= actions.loc[closed, "created_date"]
).all(), "Invalid action closure dates"

assert (
    actions["due_date"] >= actions["created_date"]
).all(), "Invalid action due dates"

assert hours["hours_worked"].notna().all()

assert (hours["hours_worked"] > 0).all()

assert (hours["employee_count"] > 0).all()

assert inspections[
    "compliance_score"
].between(0, 100).all()

assert (
    incidents["dart_case"]
    <= incidents["recordable"]
).all(), "DART cases exceed recordable cases"

assert (
    incidents["lost_workdays"] >= 0
).all()

print("Business rule validations passed")


# ==========================================
# 6. PRIMARY KEY VALIDATION
# ==========================================

primary_keys = {
    "facilities": ["facility_id"],
    "departments": ["department_id"],
    "shifts": ["shift_id"],
    "work_hours": [
        "work_date",
        "facility_id",
        "department_id",
        "shift_id"
    ],
    "incidents": ["incident_id"],
    "training": ["training_id"],
    "inspections": ["inspection_id"],
    "corrective_actions": ["action_id"]
}

for name, keys in primary_keys.items():

    assert not data[name][keys].isna().any().any(), (
        f"Missing primary key in {name}"
    )

    assert not data[name].duplicated(
        subset=keys
    ).any(), f"Duplicate primary key in {name}"

print("Primary key validations passed")


# ==========================================
# 7. FOREIGN KEY VALIDATION
# ==========================================

references = {
    "facility_id": "facilities",
    "department_id": "departments",
    "shift_id": "shifts",
    "inspection_id": "inspections"
}

for name, df in data.items():

    for key, parent in references.items():

        if key in df.columns and name != parent:

            valid = df[key].isin(
                data[parent][key]
            )

            assert valid.all(), (
                f"Invalid {key} in {name}"
            )

# Every incident must have matching exposure data

exposure_keys = [
    "work_date",
    "facility_id",
    "department_id",
    "shift_id"
]

incident_exposure = incidents.rename(
    columns={"incident_date": "work_date"}
).merge(
    hours[exposure_keys],
    on=exposure_keys,
    how="left",
    indicator=True,
    validate="many_to_one"
)

assert incident_exposure["_merge"].eq(
    "both"
).all(), "Incident without matching work hours"

print("Foreign key validations passed")


# ==========================================
# 8. EXPORT PROCESSED DATA
# ==========================================

for name, df in data.items():

    df.to_csv(
        PROCESSED / f"{name}.csv",
        index=False
    )

print("Processed CSV files exported")


# ==========================================
# 9. LOAD RAW DATA INTO STAGING
# ==========================================

print("\nLoading raw staging tables...")

with engine.begin() as conn:

    for name, df in raw_data.items():

        df.to_sql(
            name,
            conn,
            schema="staging",
            if_exists="replace",
            index=False,
            chunksize=5000
        )

        print(
            f"staging.{name}: "
            f"{len(df):,} records loaded"
        )


# ==========================================
# 10. LOAD CLEANED DATA INTO WAREHOUSE
# ==========================================

table_names = {
    "facilities": "dim_facility",
    "departments": "dim_department",
    "shifts": "dim_shift",
    "work_hours": "fact_work_hours",
    "incidents": "fact_incidents",
    "training": "fact_training",
    "inspections": "fact_inspections",
    "corrective_actions": "fact_corrective_actions"
}

print("\nLoading warehouse tables...")

reconciliation = []

with engine.begin() as conn:

    for name, df in data.items():

        table = table_names[name]

        df.to_sql(
            table,
            conn,
            schema="warehouse",
            if_exists="replace",
            index=False,
            chunksize=5000
        )

        database_count = conn.execute(
            text(
                f"SELECT COUNT(*) "
                f"FROM warehouse.{table}"
            )
        ).scalar()

        assert database_count == len(df), (
            f"Row count mismatch in {table}"
        )

        reconciliation.append({
            "dataset": name,
            "raw_records": len(raw_data[name]),
            "processed_records": len(df),
            "database_records": database_count,
            "removed_records": (
                len(raw_data[name]) - len(df)
            ),
            "status": "Passed"
        })

        print(
            f"warehouse.{table}: "
            f"{database_count:,} records loaded"
        )


# ==========================================
# 11. EXPORT ETL AUDIT REPORT
# ==========================================

audit_df = pd.DataFrame(audit)

reconciliation_df = pd.DataFrame(
    reconciliation
)

audit_df.to_csv(
    REPORTS / "etl_audit_log.csv",
    index=False
)

reconciliation_df.to_csv(
    REPORTS / "etl_reconciliation.csv",
    index=False
)

with pd.ExcelWriter(
    REPORTS / "etl_quality_report.xlsx",
    engine="openpyxl"
) as writer:

    audit_df.to_excel(
        writer,
        sheet_name="Transformation Audit",
        index=False
    )

    reconciliation_df.to_excel(
        writer,
        sheet_name="Reconciliation",
        index=False
    )

print("\n" + "=" * 65)
print("ETL PIPELINE COMPLETED SUCCESSFULLY")

print(
    "Raw records:",
    f"{sum(len(df) for df in raw_data.values()):,}"
)

print(
    "Cleaned records:",
    f"{sum(len(df) for df in data.values()):,}"
)

print("Duplicates removed:", duplicates)
print("Working hours imputed:", missing_hours)
print("All warehouse row counts reconciled")
print("ETL audit reports generated")
