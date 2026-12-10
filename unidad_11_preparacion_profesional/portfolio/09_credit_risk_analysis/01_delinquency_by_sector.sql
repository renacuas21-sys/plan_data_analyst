WITH portfolio (loan_id, sector, outstanding_balance_mxn, days_past_due) AS (
    VALUES
        ('P01', 'Retail',        500000,  0),
        ('P02', 'Retail',        250000, 45),
        ('P03', 'Retail',        150000, 95),
        ('P04', 'Services',      700000, 12),
        ('P05', 'Services',      100000, 30),
        ('P06', 'Manufacturing', 900000,  0),
        ('P07', 'Manufacturing', 300000, 65)
)
SELECT
    sector,
    COUNT(*) AS active_loans,
    SUM(outstanding_balance_mxn) AS total_balance_mxn,
    COALESCE(SUM(outstanding_balance_mxn) FILTER (WHERE days_past_due >= 30), 0)
        AS balance_30_plus_mxn,
    ROUND(
        100.0 * COALESCE(
            SUM(outstanding_balance_mxn) FILTER (WHERE days_past_due >= 30), 0
        ) / NULLIF(SUM(outstanding_balance_mxn), 0), 2
    ) AS balance_30_plus_pct
FROM portfolio
GROUP BY sector
ORDER BY balance_30_plus_mxn DESC, sector;
