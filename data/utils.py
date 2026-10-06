import pandas as pd

# Read the combined CSV.
df = pd.read_csv(r"data\processed\slurry_viscosities_all.csv")

run_col = "Run_ID"
point_col = "Point No."

# Keep the existing row order.
df[point_col] = pd.to_numeric(df[point_col], errors="raise")

# Count sweeps separately for each run.
sweep_number = (
    df[point_col].eq(1)
    .groupby(df[run_col])
    .cumsum()
)

# Assign measurement index: sweeps 1–2 → 1, 3–4 → 2, 5–6 → 3.
df["measurement_index"] = ((sweep_number - 1) // 2 + 1).astype(int)

# Save the updated table.
df.to_csv(r"data\processed\slurry_viscosities_all_with_measurement_index.csv", index=False)