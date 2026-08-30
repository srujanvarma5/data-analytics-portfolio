import pandas as pd

df = pd.read_csv("customer_churn.csv")

print(df.groupby("contract")["churn"].mean().sort_values(ascending=False))
print(df.groupby("autopay")["churn"].mean())
print(df.groupby("support_tickets")["churn"].mean().head(10))
