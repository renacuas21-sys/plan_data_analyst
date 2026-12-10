WITH pilot (sku, days_before, days_after) AS (
    VALUES
        ('SKU01', 6, 4),
        ('SKU02', 5, 4),
        ('SKU03', 4, 4),
        ('SKU04', 8, 5),
        ('SKU05', 3, 4),
        ('SKU06', 7, 5),
        ('SKU07', 5, 4),
        ('SKU08', 4, 4)
)
SELECT
    COUNT(*) AS paired_products,
    ROUND(AVG(days_before), 2) AS avg_days_before,
    ROUND(AVG(days_after), 2) AS avg_days_after,
    ROUND(AVG(days_after - days_before), 2) AS avg_change_days,
    COUNT(*) FILTER (WHERE days_after < days_before) AS improved,
    COUNT(*) FILTER (WHERE days_after = days_before) AS unchanged,
    COUNT(*) FILTER (WHERE days_after > days_before) AS worsened
FROM pilot;
