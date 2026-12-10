WITH budget (product, units, unit_price, unit_cost) AS (
    VALUES
        ('A', 600, 100, 60),
        ('B', 400, 150, 90)
),
actual_sales (sale_id, product, units, unit_price, unit_cost) AS (
    VALUES
        (1, 'A', 200, 105, 62),
        (2, 'A', 300, 105, 62),
        (3, 'B', 300, 145, 95),
        (4, 'B', 400, 145, 95)
),
actual_by_product AS (
    SELECT
        product,
        SUM(units) AS actual_units,
        SUM(units * (unit_price - unit_cost)) AS actual_contribution
    FROM actual_sales
    GROUP BY product
),
product_variances AS (
    SELECT
        b.product,
        b.units * (b.unit_price - b.unit_cost) AS budget_contribution,
        a.actual_contribution
    FROM budget AS b
    JOIN actual_by_product AS a
        ON b.product = a.product
),
ranked_variances AS (
    SELECT
        product,
        budget_contribution,
        actual_contribution,
        actual_contribution - budget_contribution AS contribution_variance
    FROM product_variances
)
SELECT
    product,
    budget_contribution,
    actual_contribution,
    contribution_variance,
    DENSE_RANK() OVER (ORDER BY contribution_variance DESC) AS variance_rank,
    SUM(contribution_variance) OVER () AS total_contribution_variance
FROM ranked_variances
ORDER BY variance_rank, product;
