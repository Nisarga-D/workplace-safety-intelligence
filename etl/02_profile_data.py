
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]

RAW = ROOT / "data" / "raw"
REPORTS = ROOT / "reports"

REPORTS.mkdir(parents=True, exist_ok=True)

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

summary = []
column_profiles = []

print("\nWHS DATA QUALITY PROFILING")
print("=" * 65)

for file in sorted(RAW.glob("*.csv")):

    df = pd.read_csv(file)
    name = file.stem

    rows = len(df)
    columns = len(df.columns)

    duplicate_rows = int(
        df.duplicated().sum()
    )

    key_duplicates = int(
        df.duplicated(
            subset=primary_keys[name]
        ).sum()
    )

    missing_cells = int(
        df.isna().sum().sum()
    )

    missing_pct = round(
        missing_cells / (rows * columns) * 100,
        4
    )

    summary.append({
        "dataset": name,
        "total_rows": rows,
        "total_columns": columns,
        "duplicate_rows": duplicate_rows,
        "duplicate_primary_keys": key_duplicates,
        "missing_cells": missing_cells,
        "missing_percentage": missing_pct
    })

    print(f"\nDataset: {name}")
    print(f"Rows: {rows:,}")
    print(f"Columns: {columns}")
    print(f"Duplicate rows: {duplicate_rows:,}")
    print(f"Duplicate keys: {key_duplicates:,}")
    print(f"Missing cells: {missing_cells:,}")

    for col in df.columns:

        missing = int(df[col].isna().sum())

        column_profiles.append({
            "dataset": name,
            "column": col,
            "data_type": str(df[col].dtype),
            "missing_count": missing,
            "missing_percentage": round(
                missing / rows * 100, 4
            ),
            "unique_values": df[col].nunique()
        })

        if missing > 0:
            print(f"  Missing {col}: {missing:,}")


summary_df = pd.DataFrame(summary)

columns_df = pd.DataFrame(column_profiles)

summary_df.to_csv(
    REPORTS / "data_quality_summary.csv",
    index=False
)

columns_df.to_csv(
    REPORTS / "column_quality_profile.csv",
    index=False
)

with pd.ExcelWriter(
    REPORTS / "data_quality_report.xlsx",
    engine="openpyxl"
) as writer:

    summary_df.to_excel(
        writer,
        sheet_name="Dataset Summary",
        index=False
    )

    columns_df.to_excel(
        writer,
        sheet_name="Column Profile",
        index=False
    )

print("\n" + "=" * 65)
print("DATA PROFILING COMPLETE")
print(f"Datasets profiled: {len(summary_df)}")
print(f"Total records: {summary_df['total_rows'].sum():,}")
print(f"Reports saved to: {REPORTS}")
