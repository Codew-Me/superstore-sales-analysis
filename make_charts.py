# Draws the README charts from the SQL results in results/.
import os
import pandas as pd
import matplotlib.pyplot as plt

os.makedirs("images", exist_ok=True)
BLUE, RED = "#1a5fc0", "#d9534f"

# Chart 1: profit by sub-category (losses in red)
s = pd.read_csv("results/q4_sub_category.csv").sort_values("profit")
fig, ax = plt.subplots(figsize=(9, 6))
colors = [RED if p < 0 else BLUE for p in s["profit"]]
ax.barh(s["product_sub_category"], s["profit"] / 1000, color=colors)
ax.axvline(0, color="#333333", linewidth=0.8)
ax.set_xlabel("Profit ($ thousand)")
ax.set_title("Profit by sub-category, 2009-2012")
ax.spines[["top", "right"]].set_visible(False)
plt.tight_layout()
plt.savefig("images/profit_by_sub_category.png", dpi=150)
plt.close()

# Chart 2: profit margin by discount band
d = pd.read_csv("results/q7_discount_bands.csv")
fig, ax = plt.subplots(figsize=(6, 4))
ax.bar(d["discount_band"], d["profit_margin_pct"], color=BLUE)
ax.set_ylim(0, d["profit_margin_pct"].max() + 3)
ax.set_ylabel("Profit margin (%)")
ax.set_xlabel("Discount")
ax.set_title("Profit margin by discount level")
ax.spines[["top", "right"]].set_visible(False)
for i, v in enumerate(d["profit_margin_pct"]):
    ax.text(i, v + 0.3, f"{v}%", ha="center")
plt.tight_layout()
plt.savefig("images/margin_by_discount.png", dpi=150)
plt.close()

# Chart 3: sales and margin by category
c = pd.read_csv("results/q3_category.csv")
fig, ax = plt.subplots(figsize=(7, 4))
ax.bar(c["product_category"], c["sales"] / 1e6, color=BLUE)
ax.set_ylabel("Sales ($ million)")
ax.set_title("Sales by category (label = profit margin)")
ax.spines[["top", "right"]].set_visible(False)
for i, (v, m) in enumerate(zip(c["sales"] / 1e6, c["profit_margin_pct"])):
    ax.text(i, v + 0.1, f"{m}% margin", ha="center")
ax.set_ylim(0, c["sales"].max() / 1e6 + 1)
plt.tight_layout()
plt.savefig("images/sales_by_category.png", dpi=150)
plt.close()
print("charts saved")
