WITH cutoff AS (
    SELECT DATE '2026-01-16' AS as_of_date
),
open_orders (order_id, supplier, promised_date, ordered_qty, received_qty) AS (
    VALUES
        ('PO07', 'Supplier B', DATE '2026-01-13', 200,  0),
        ('PO08', 'Supplier A', DATE '2026-01-16', 100,  0),
        ('PO09', 'Supplier B', DATE '2026-01-19', 150, 50)
)
SELECT
    po.order_id,
    po.supplier,
    po.promised_date,
    po.ordered_qty - po.received_qty AS pending_qty,
    GREATEST(c.as_of_date - po.promised_date, 0) AS days_overdue,
    CASE
        WHEN po.promised_date < c.as_of_date THEN 'Overdue'
        WHEN po.promised_date = c.as_of_date THEN 'Due today'
        ELSE 'Not due yet'
    END AS order_status
FROM open_orders AS po
CROSS JOIN cutoff AS c
WHERE po.received_qty < po.ordered_qty
ORDER BY po.promised_date, po.order_id;
