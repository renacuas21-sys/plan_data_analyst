import csv
from pathlib import Path
from statistics import mean

csv_path = Path(__file__).with_name("bimbo_quarterly_sales.csv")

with csv_path.open(encoding="utf-8", newline="") as file:
    sales = {
        row["period"]: int(row["net_sales_mxn_millions"])
        for row in csv.DictReader(file)
    }

errors = []
print("period | actual | forecast | absolute_error")

for quarter in range(1, 5):
    period = f"2025Q{quarter}"
    actual = sales[period]
    forecast = sales[f"2024Q{quarter}"]
    absolute_error = abs(actual - forecast)
    errors.append(absolute_error)

    print(f"{period} | {actual:,} | {forecast:,} | {absolute_error:,}")

print(f"\nMAE: {mean(errors):,.0f} million MXN")

sales_2022 = sum(sales[f"2022Q{quarter}"] for quarter in range(1, 5))
sales_2024 = sum(sales[f"2024Q{quarter}"] for quarter in range(1, 5))
annual_growth = (sales_2024 / sales_2022) ** (1 / 2) - 1

growth_errors = []
print(f"\nHistorical annual growth: {annual_growth:.2%}")
print("period | actual | growth_forecast | absolute_error")

for quarter in range(1, 5):
    period = f"2025Q{quarter}"
    actual = sales[period]
    forecast = sales[f"2024Q{quarter}"] * (1 + annual_growth)
    absolute_error = abs(actual - forecast)
    growth_errors.append(absolute_error)

    print(f"{period} | {actual:,} | {forecast:,.0f} | {absolute_error:,.0f}")

print(f"\nBaseline MAE: {mean(errors):,.0f} million MXN")
print(f"Growth-adjusted MAE: {mean(growth_errors):,.0f} million MXN")

output_path = csv_path.with_name("forecast_comparison_2025.csv")

with output_path.open("w", encoding="utf-8", newline="") as file:
    writer = csv.writer(file, lineterminator="\n")
    writer.writerow([
        "period", "actual", "baseline_forecast", "growth_forecast",
        "baseline_absolute_error", "growth_absolute_error",
    ])

    for quarter, (baseline_error, growth_error) in enumerate(
        zip(errors, growth_errors), start=1
    ):
        period = f"2025Q{quarter}"
        baseline_forecast = sales[f"2024Q{quarter}"]
        writer.writerow([
            period,
            sales[period],
            baseline_forecast,
            round(baseline_forecast * (1 + annual_growth), 2),
            baseline_error,
            round(growth_error, 2),
        ])

print(f"\nSaved: {output_path.name}")

import csv
from pathlib import Path

import matplotlib.pyplot as plt
from matplotlib.ticker import StrMethodFormatter

folder = Path(__file__).resolve().parent

with (folder / "forecast_comparison_2025.csv").open(
    encoding="utf-8", newline=""
) as file:
    rows = list(csv.DictReader(file))

periods = [row["period"] for row in rows]

fig, ax = plt.subplots(figsize=(9, 5), layout="constrained")
for column, label, style in [
    ("actual", "Actual sales", "o-"),
    ("baseline_forecast", "Same quarter in 2024", "s--"),
    ("growth_forecast", "Growth-adjusted forecast", "^--"),
]:
    values = [float(row[column]) for row in rows]
    ax.plot(periods, values, style, label=label)

ax.set_title("Grupo Bimbo | 2025 Quarterly Sales Forecast")
ax.set_ylabel("Net sales (MXN millions)")
ax.yaxis.set_major_formatter(StrMethodFormatter("{x:,.0f}"))
ax.grid(axis="y", alpha=0.25)
ax.legend()
fig.savefig(folder / "bimbo_forecast_2025.png", dpi=180)
