WITH portfolio (loan_id, sector, outstanding_balance_mxn, days_past_due) AS (
    VALUES
        ('P01', 'Retail',        500000,  0),
        ('P02', 'Retail',        250000, 45),
        ('P03', 'Retail',        150000, 95),
        ('P04', 'Services',      700000, 12),
        ('P05', 'Services',      100000, 30),
        ('P06', 'Manufacturing', 900000,  0),
        ('P07', 'Manufacturing', 300000, 65)
),
classified AS (
    SELECT
        outstanding_balance_mxn,
        CASE
            WHEN days_past_due = 0 THEN 1
            WHEN days_past_due < 30 THEN 2
            WHEN days_past_due < 60 THEN 3
            WHEN days_past_due < 90 THEN 4
            ELSE 5
        END AS bucket_id
    FROM portfolio
),
buckets (bucket_id, aging_bucket) AS (
    VALUES (1, '0'), (2, '1-29'), (3, '30-59'), (4, '60-89'), (5, '90+')
)
SELECT
    b.aging_bucket,
    COUNT(c.bucket_id) AS loan_count,
    COALESCE(SUM(c.outstanding_balance_mxn), 0) AS balance_mxn
FROM buckets AS b
LEFT JOIN classified AS c ON c.bucket_id = b.bucket_id
GROUP BY b.bucket_id, b.aging_bucket
ORDER BY b.bucket_id;
