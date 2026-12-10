# Grupo Bimbo | Quarterly Sales Forecast

Can a historical growth adjustment improve on a forecast that uses
sales from the same quarter of the previous year?

## Method

The baseline uses reported 2024 quarterly sales to forecast 2025.
The second method applies the compound annual growth rate calculated
from the 2022 and 2024 totals of the quarterly series. Actual 2025
sales are used only to evaluate both forecasts.

## Results

| Method | Mean absolute error (MXN millions) |
|---|---:|
| Same quarter in 2024 | 5,730 |
| Growth-adjusted forecast | 5,208 |

The growth adjustment reduced average error by 9.1% and improved
three of four quarters. In Q4, it increased the overestimate.
The evaluation covers four quarters in one year.

![Actual and forecast quarterly sales for 2025](bimbo_forecast_2025.png)

## Run the analysis

```bash
python -m pip install matplotlib==3.9.4
python forecast.py
```

Run these commands from the project folder in a Python environment.
The script generates the comparison CSV and the chart.

- [Quarterly sales data](bimbo_quarterly_sales.csv)
- [2025 forecast comparison](forecast_comparison_2025.csv)
- [Source: Grupo Bimbo quarterly reports](https://www.grupobimbo.com/es/inversionistas/reportes/reportes-trimestrales)

The CSV identifies the source report for each quarter. For Q1 2024,
the baseline uses the MXN 93,221 million originally reported in 1T24.
