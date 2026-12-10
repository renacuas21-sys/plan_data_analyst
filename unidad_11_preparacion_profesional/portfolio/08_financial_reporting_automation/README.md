# Project 08 | Financial Reporting Automation

Generate a monthly budget versus actual P&L in Excel from two CSV inputs.

Install openpyxl in your Python environment and run from this folder:

```bash
python3 report.py examples/budget.csv examples/actual.csv monthly_report.xlsx
```

Each file contains one row per month, with revenue, variable costs, and fixed expenses in MXN. Enter costs as positive amounts. The favorable variance is actual less budget for revenue and profit and budget less actual for expenses.

January reproduces the simulated [Project 06](../06_budget_variance_analysis/README.md) totals of MXN 28,000 in budgeted operating profit and MXN 34,500 actual. February is an illustrative second month with a variance of MXN -2,000.
