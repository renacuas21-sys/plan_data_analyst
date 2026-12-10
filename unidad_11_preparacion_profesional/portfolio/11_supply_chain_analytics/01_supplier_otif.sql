WITH purchase_orders (
    order_id, supplier, promised_date, received_date, ordered_qty, received_qty
) AS (
    VALUES
        ('PO01', 'Supplier A', DATE '2026-01-10', DATE '2026-01-10', 100, 100),
        ('PO02', 'Supplier A', DATE '2026-01-12', DATE '2026-01-14', 200, 200),
        ('PO03', 'Supplier A', DATE '2026-01-15', DATE '2026-01-14', 150, 150),
        ('PO04', 'Supplier B', DATE '2026-01-10', DATE '2026-01-09', 100,  80),
        ('PO05', 'Supplier B', DATE '2026-01-12', DATE '2026-01-13', 200, 150),
        ('PO06', 'Supplier B', DATE '2026-01-15', DATE '2026-01-15', 120, 120)
),
supplier_metrics AS (
    SELECT
        supplier,
        COUNT(*) AS orders,
        COUNT(*) FILTER (WHERE received_date > promised_date) AS late_orders,
        COUNT(*) FILTER (WHERE received_qty < ordered_qty) AS short_orders,
        COUNT(*) FILTER (
            WHERE received_date <= promised_date AND received_qty >= ordered_qty
        ) AS otif_orders
    FROM purchase_orders
    GROUP BY supplier
)
SELECT
    supplier,
    orders,
    late_orders,
    short_orders,
    otif_orders,
    ROUND(100.0 * otif_orders / orders, 2) AS otif_pct
FROM supplier_metrics
ORDER BY otif_pct, supplier;
