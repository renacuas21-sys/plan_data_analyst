# Project 07 | Advanced SQL Analytics

This PostgreSQL project extends the budget variance analysis from Project 06.
It compares budgeted and actual contribution by product, ranks the drivers
of the variance, and reconciles the operating profit variance to the Excel case.

## Queries

Run each script separately in PostgreSQL. The sample data is defined within
each script using `VALUES`.

| Script | Purpose |
| --- | --- |
| [01_budget_vs_actual.sql](01_budget_vs_actual.sql) | Aggregates sales transactions by product before joining them to the product-level budget. |
| [02_variance_ranking.sql](02_variance_ranking.sql) | Uses `DENSE_RANK()` to rank product variances and `SUM() OVER ()` to show the total alongside each product. |
| [03_operating_profit_reconciliation.sql](03_operating_profit_reconciliation.sql) | Calculates budgeted and actual operating profit and checks the variance against the MXN 6,500 Excel benchmark. |

## Results

| Metric | Amount (MXN) |
| --- | ---: |
| Product B contribution variance | +11,000 |
| Product A contribution variance | -2,500 |
| Total contribution variance | +8,500 |
| Impact of higher fixed expenses | -2,000 |
| Budgeted operating profit | 28,000 |
| Actual operating profit | 34,500 |
| Operating profit variance | +6,500 |
| Difference from Excel benchmark | 0 |
