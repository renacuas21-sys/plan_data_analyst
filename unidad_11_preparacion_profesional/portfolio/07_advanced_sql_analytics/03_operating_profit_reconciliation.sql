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
contribution_totals AS (
    SELECT
        (SELECT SUM(units * (unit_price - unit_cost)) FROM budget)
            AS budget_contribution,
        (SELECT SUM(units * (unit_price - unit_cost)) FROM actual_sales)
            AS actual_contribution
),
fixed_expenses (budget_fixed_expenses, actual_fixed_expenses) AS (
    VALUES (20000, 22000)
),
operating_profit AS (
    SELECT
        c.budget_contribution - f.budget_fixed_expenses AS budget_profit,
        c.actual_contribution - f.actual_fixed_expenses AS actual_profit
    FROM contribution_totals AS c
    CROSS JOIN fixed_expenses AS f
)
SELECT
    budget_profit,
    actual_profit,
    actual_profit - budget_profit AS profit_variance,
    (actual_profit - budget_profit) - 6500 AS difference_vs_excel
FROM operating_profit;
