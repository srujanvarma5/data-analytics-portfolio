import pandas as pd
from scipy.stats import chi2_contingency

df = pd.read_csv("ecommerce_ab_test.csv")
summary = df.groupby("group")["purchase"].agg(["count","sum","mean"])
print(summary)

table = pd.crosstab(df["group"], df["purchase"])
chi2, p, dof, expected = chi2_contingency(table)
print("p-value:", p)
