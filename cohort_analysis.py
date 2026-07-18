from pathlib import Path
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt


# Load Dataset
BASE_DIR = Path(__file__).resolve().parent
DATASET_PATH = BASE_DIR / "Dataset.csv"
OUTPUT_DIR = BASE_DIR

df = pd.read_csv(DATASET_PATH)


df["Transaction Time"] = pd.to_datetime(df["Transaction Time"], dayfirst=True, errors="coerce")


df["TransactionMonth"] = df["Transaction Time"].dt.to_period("M")


cohort = (
    df.groupby("User Id")["TransactionMonth"]
      .min()
      .reset_index()
      .rename(columns={"TransactionMonth": "CohortMonth"})
)

df = df.merge(cohort, on="User Id")


df["CohortIndex"] = (
    (df["TransactionMonth"].dt.year - df["CohortMonth"].dt.year) * 12
    + (df["TransactionMonth"].dt.month - df["CohortMonth"].dt.month)
    + 1
)


cohort_data = (
    df.groupby(["CohortMonth", "CohortIndex"])["User Id"]
      .nunique()
      .reset_index()
)

cohort_table = cohort_data.pivot(
    index="CohortMonth",
    columns="CohortIndex",
    values="User Id"
)




# Save CSV
cohort_table.to_csv(OUTPUT_DIR / "q4_cohort_table.csv")

print(cohort_table)





# Heatmap
plt.figure(figsize=(10,6))

sns.heatmap(
    cohort_table,
    annot=True,
    cmap="Blues",
    fmt=".0f"
)

plt.title("User Cohort Analysis")
plt.xlabel("Months Since First Transaction")
plt.ylabel("Cohort Month")

plt.tight_layout()
plt.savefig(OUTPUT_DIR / "q4_cohort_heatmap.png", dpi=300)
plt.show()