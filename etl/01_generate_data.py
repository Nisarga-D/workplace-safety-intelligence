
from pathlib import Path
import numpy as np
import pandas as pd

# Reproducibility
rng = np.random.default_rng(42)

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
RAW.mkdir(parents=True, exist_ok=True)

# ------------------------------------------
# 1. FACILITIES
# ------------------------------------------

locations = {
    "India": ["Bengaluru", "Mumbai", "Delhi",
              "Hyderabad", "Chennai"],
    "USA": ["Seattle", "Dallas", "Phoenix",
            "Chicago", "Atlanta"],
    "UK": ["London", "Manchester", "Birmingham",
           "Leeds", "Bristol"],
    "Germany": ["Berlin", "Hamburg", "Munich",
                "Frankfurt", "Cologne"],
    "Canada": ["Toronto", "Vancouver", "Calgary",
               "Ottawa", "Montreal"],
    "Australia": ["Sydney", "Melbourne", "Perth",
                  "Brisbane", "Adelaide"]
}

facilities = []

for country, cities in locations.items():
    for city in cities:
        facilities.append({
            "facility_id": f"FC{len(facilities)+1:03d}",
            "country": country,
            "city": city,
            "facility_type": rng.choice([
                "Fulfillment Center",
                "Sortation Center",
                "Distribution Center"
            ]),
            "risk_multiplier": round(
                rng.uniform(0.7, 1.5), 2
            )
        })

facilities = pd.DataFrame(facilities)

# ------------------------------------------
# 2. DEPARTMENTS AND SHIFTS
# ------------------------------------------

departments = pd.DataFrame({
    "department_id": [
        "D01", "D02", "D03", "D04", "D05", "D06"
    ],
    "department_name": [
        "Receiving", "Stowing", "Picking",
        "Packing", "Dispatch", "Maintenance"
    ],
    "risk_multiplier": [
        1.1, 1.4, 1.3, 0.8, 1.0, 1.5
    ]
})

shifts = pd.DataFrame({
    "shift_id": ["S01", "S02", "S03"],
    "shift_name": ["Morning", "Evening", "Night"],
    "risk_multiplier": [0.9, 1.0, 1.35]
})

dates = pd.date_range(
    "2024-01-01",
    "2025-12-30",
    freq="D"
)

# ------------------------------------------
# 3. WORK HOURS
# ------------------------------------------

work_hours = pd.MultiIndex.from_product(
    [
        dates,
        facilities["facility_id"],
        departments["department_id"],
        shifts["shift_id"]
    ],
    names=[
        "work_date",
        "facility_id",
        "department_id",
        "shift_id"
    ]
).to_frame(index=False)

n = len(work_hours)

work_hours["employee_count"] = rng.integers(
    15, 81, size=n
)

work_hours["hours_worked"] = (
    work_hours["employee_count"]
    * rng.uniform(6.5, 8.5, size=n)
).round(2)

# Seasonal increase in workload
peak = work_hours["work_date"].dt.month.isin([11, 12])

work_hours.loc[peak, "hours_worked"] *= 1.2

work_hours["hours_worked"] = (
    work_hours["hours_worked"].round(2)
)

# ------------------------------------------
# 4. SAFETY INCIDENTS
# ------------------------------------------

risk = work_hours.merge(
    facilities[["facility_id", "risk_multiplier"]],
    on="facility_id"
).rename(columns={
    "risk_multiplier": "facility_risk"
})

risk = risk.merge(
    departments[["department_id", "risk_multiplier"]],
    on="department_id"
).rename(columns={
    "risk_multiplier": "department_risk"
})

risk = risk.merge(
    shifts[["shift_id", "risk_multiplier"]],
    on="shift_id"
).rename(columns={
    "risk_multiplier": "shift_risk"
})

# Simulated baseline of 10 incidents per
# 200,000 working hours before risk adjustments

expected_incidents = (
    risk["hours_worked"]
    * (10 / 200000)
    * risk["facility_risk"]
    * risk["department_risk"]
    * risk["shift_risk"]
)

incident_counts = rng.poisson(expected_incidents)

incidents = risk.loc[
    risk.index.repeat(incident_counts),
    [
        "work_date", "facility_id",
        "department_id", "shift_id"
    ]
].reset_index(drop=True)

incidents.rename(
    columns={"work_date": "incident_date"},
    inplace=True
)

n_inc = len(incidents)

incidents.insert(
    0,
    "incident_id",
    [f"INC{i+1:06d}" for i in range(n_inc)]
)

incidents["incident_type"] = rng.choice(
    [
        "Slip or Fall",
        "Musculoskeletal Injury",
        "Equipment Contact",
        "Manual Handling",
        "Cut or Abrasion",
        "Near Miss"
    ],
    size=n_inc,
    p=[0.20, 0.25, 0.10, 0.20, 0.10, 0.15]
)

incidents["severity"] = rng.choice(
    [
        "First Aid",
        "Medical Treatment",
        "Restricted Duty",
        "Lost Time"
    ],
    size=n_inc,
    p=[0.50, 0.25, 0.15, 0.10]
)

near_miss = incidents["incident_type"].eq("Near Miss")
incidents.loc[near_miss, "severity"] = "Near Miss"

incidents["recordable"] = (
    incidents["severity"].isin([
        "Medical Treatment",
        "Restricted Duty",
        "Lost Time"
    ])
).astype(int)

incidents["dart_case"] = (
    incidents["severity"].isin([
        "Restricted Duty",
        "Lost Time"
    ])
).astype(int)

incidents["lost_workdays"] = np.where(
    incidents["severity"].eq("Lost Time"),
    rng.integers(1, 31, size=n_inc),
    0
)

incidents["root_cause"] = rng.choice(
    [
        "Ergonomic Risk",
        "Procedure Non-compliance",
        "Equipment Failure",
        "Housekeeping",
        "Insufficient Training",
        "Environmental Hazard"
    ],
    size=n_inc
)

# ------------------------------------------
# 5. SAFETY TRAINING
# ------------------------------------------

n_training = 25000

training = pd.DataFrame({
    "training_id": [
        f"TR{i+1:06d}" for i in range(n_training)
    ],
    "facility_id": rng.choice(
        facilities["facility_id"], n_training
    ),
    "department_id": rng.choice(
        departments["department_id"], n_training
    ),
    "assigned_date": rng.choice(dates, n_training),
    "training_type": rng.choice(
        [
            "Ergonomics",
            "Equipment Safety",
            "Emergency Response",
            "Manual Handling",
            "General Safety"
        ],
        n_training
    ),
    "status": rng.choice(
        ["Completed", "Pending", "Overdue"],
        n_training,
        p=[0.88, 0.07, 0.05]
    )
})

training["completion_date"] = (
    training["assigned_date"]
    + pd.to_timedelta(
        rng.integers(1, 31, n_training),
        unit="D"
    )
)

training.loc[
    training["status"] != "Completed",
    "completion_date"
] = pd.NaT

# ------------------------------------------
# 6. SAFETY INSPECTIONS
# ------------------------------------------

n_inspections = 6000

inspections = pd.DataFrame({
    "inspection_id": [
        f"INS{i+1:06d}"
        for i in range(n_inspections)
    ],
    "facility_id": rng.choice(
        facilities["facility_id"], n_inspections
    ),
    "department_id": rng.choice(
        departments["department_id"], n_inspections
    ),
    "inspection_date": rng.choice(
        dates, n_inspections
    ),
    "inspection_type": rng.choice(
        [
            "Routine",
            "Ergonomic",
            "Equipment",
            "Compliance"
        ],
        n_inspections
    ),
    "compliance_score": rng.integers(
        55, 101, n_inspections
    )
})

inspections["result"] = np.where(
    inspections["compliance_score"] >= 80,
    "Pass",
    "Fail"
)

# ------------------------------------------
# 7. CORRECTIVE ACTIONS
# ------------------------------------------

n_actions = 8000

actions = pd.DataFrame({
    "action_id": [
        f"ACT{i+1:06d}" for i in range(n_actions)
    ],
    "inspection_id": rng.choice(
        inspections["inspection_id"], n_actions
    ),
    "priority": rng.choice(
        ["Low", "Medium", "High", "Critical"],
        n_actions,
        p=[0.25, 0.40, 0.25, 0.10]
    ),
    "status": rng.choice(
        ["Closed", "Open", "In Progress"],
        n_actions,
        p=[0.80, 0.10, 0.10]
    )
})

actions = actions.merge(
    inspections[
        [
            "inspection_id",
            "facility_id",
            "department_id",
            "inspection_date"
        ]
    ],
    on="inspection_id",
    how="left"
)

actions.rename(
    columns={"inspection_date": "created_date"},
    inplace=True
)

actions["due_date"] = (
    actions["created_date"]
    + pd.to_timedelta(30, unit="D")
)

actions["closed_date"] = (
    actions["created_date"]
    + pd.to_timedelta(
        rng.integers(1, 61, n_actions),
        unit="D"
    )
)

actions.loc[
    actions["status"] != "Closed",
    "closed_date"
] = pd.NaT

# ------------------------------------------
# 8. INTRODUCE DATA QUALITY ISSUES
# ------------------------------------------

# Missing root causes
missing_idx = incidents.sample(
    frac=0.02, random_state=42
).index

incidents.loc[missing_idx, "root_cause"] = None

# Inconsistent formatting
format_idx = incidents.sample(
    frac=0.03, random_state=43
).index

incidents.loc[format_idx, "incident_type"] = (
    incidents.loc[format_idx, "incident_type"]
    .str.lower()
    .str.strip()
    + " "
)

# Duplicate incident records
duplicates = incidents.sample(
    frac=0.01, random_state=44
)

incidents = pd.concat(
    [incidents, duplicates],
    ignore_index=True
)

# Missing work hours
missing_hours = work_hours.sample(
    frac=0.001, random_state=42
).index

work_hours.loc[
    missing_hours, "hours_worked"
] = np.nan

# ------------------------------------------
# 9. EXPORT DATASETS
# ------------------------------------------

datasets = {
    "facilities": facilities,
    "departments": departments,
    "shifts": shifts,
    "work_hours": work_hours,
    "incidents": incidents,
    "training": training,
    "inspections": inspections,
    "corrective_actions": actions
}

print("\nWHS DATA GENERATION COMPLETE")
print("-" * 50)

total = 0

for name, df in datasets.items():
    path = RAW / f"{name}.csv"
    df.to_csv(path, index=False)
    total += len(df)
    print(f"{name:25s} {len(df):>10,} rows")

print("-" * 50)
print(f"{'TOTAL RECORDS':25s} {total:>10,}")
print(f"\nFiles saved to: {RAW}")
print("Data source: Synthetic simulation")
