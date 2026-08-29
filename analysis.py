import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("../data/campaign_performance.csv")

channel = df.groupby("channel").agg(
    spend=("spend","sum"),
    revenue=("revenue","sum"),
    conversions=("conversions","sum")
).reset_index()

channel["ROAS"] = channel["revenue"] / channel["spend"]
channel["CPA"] = channel["spend"] / channel["conversions"]

print(channel.sort_values("ROAS", ascending=False).round(2))

plt.figure(figsize=(9,5))
plt.bar(channel["channel"], channel["ROAS"])
plt.xticks(rotation=25, ha="right")
plt.ylabel("ROAS")
plt.title("Return on Ad Spend by Channel")
plt.tight_layout()
plt.show()
