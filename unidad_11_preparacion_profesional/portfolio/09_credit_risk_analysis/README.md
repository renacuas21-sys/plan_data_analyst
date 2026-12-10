# Project 09 | Credit Risk Analysis

## Business question

Which sector accounts for the largest outstanding balance on SME loans
that are at least 30 days past due?

## Data and execution

The case uses a simulated snapshot of seven loans in three sectors.
Each row contains the loan ID, sector, outstanding balance in MXN,
and days past due. Run each script separately in PostgreSQL.

- [Delinquency by sector](01_delinquency_by_sector.sql)
- [Portfolio aging](02_portfolio_aging.sql)

## Results and reconciliation

| Metric | Result |
| --- | ---: |
| Total outstanding balance | MXN 2,900,000 |
| Balance on loans 30+ days past due | MXN 800,000 |
| Share of total balance 30+ days past due | 27.59% |
| Retail balance 30+ days past due | MXN 400,000 |
| Share of Retail balance 30+ days past due | 44.44% |

The five aging buckets reconcile to MXN 2,900,000 across seven loans.
The three buckets starting at 30 days reconcile to the MXN 800,000
reported across sectors.

Retail accounts for half of the portfolio's 30+ balance and contains
the only loan at 90+ days, with MXN 150,000 outstanding. In this case,
that loan is the first file to review for collections follow-up.

The 30+ metric uses the entire outstanding balance of qualifying loans.
This simulated snapshot supports concentration and aging analysis.
Assessing trends or estimating losses requires additional data.
