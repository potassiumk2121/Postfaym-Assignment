from pathlib import Path

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

from scipy.stats import norm


# Load Dataset

BASE_DIR = Path(__file__).resolve().parent.parent
DATASET_PATH = BASE_DIR / "Dataset.csv"
OUTPUT_DIR = Path(__file__).resolve().parent


df = pd.read_csv(DATASET_PATH)

print(df.head())


# Basic Information


print("\nDataset Shape")
print(df.shape)

print("\nColumns")
print(df.columns)


# Statistical Summary


amount = df["Transaction Amt"]

print("\n===== Statistical Summary =====")

print("Count :", amount.count())
print("Mean :", amount.mean())
print("Median :", amount.median())
print("Mode :", amount.mode()[0])
print("Minimum :", amount.min())
print("Maximum :", amount.max())
print("Variance :", amount.var())
print("Standard Deviation :", amount.std())

print("\nDescribe()")

print(amount.describe())


# Histogram
plt.figure(figsize=(10,6))

sns.histplot(
    amount,
    bins=20,
    kde=False,
    color="skyblue"
)

plt.title("Histogram of Transaction Amount")

plt.xlabel("Transaction Amount")

plt.ylabel("Frequency")

plt.savefig(OUTPUT_DIR / "histogram.png", dpi=300)

plt.show()



# Bell Curve
plt.figure(figsize=(10,6))

sns.histplot(
    amount,
    bins=20,
    stat="density",
    color="lightgreen"
)

xmin, xmax = plt.xlim()

x = np.linspace(xmin, xmax, 100)

p = norm.pdf(
    x,
    amount.mean(),
    amount.std()
)

plt.plot(
    x,
    p,
    color="red",
    linewidth=3
)

plt.title("Bell Curve of Transaction Amount")

plt.xlabel("Transaction Amount")

plt.ylabel("Density")

plt.savefig(OUTPUT_DIR / "bell_curve.png", dpi=300)

plt.show()



# Box Plot
plt.figure(figsize=(8,6))

sns.boxplot(
    y=amount,
    color="orange"
)

plt.title("Box Plot of Transaction Amount")

plt.ylabel("Transaction Amount")

plt.savefig(OUTPUT_DIR / "box_plot.png", dpi=300)

plt.show()