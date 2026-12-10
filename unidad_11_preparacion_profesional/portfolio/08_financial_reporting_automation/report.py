"""Generate a monthly budget versus actual P&L in Excel."""
import argparse
import csv
from datetime import date
from decimal import Decimal, InvalidOperation

from openpyxl import Workbook
from openpyxl.styles import Font

FIELDS = ("revenue", "variable_costs", "fixed_expenses")


def read_months(path):
    months = {}
    with open(path, encoding="utf-8-sig", newline="") as source:
        rows = csv.DictReader(source)
        if rows.fieldnames != ["period", *FIELDS]:
            raise ValueError(f"{path}: unexpected CSV header")
        for line, row in enumerate(rows, 2):
            try:
                period = row["period"]
                if date.fromisoformat(f"{period}-01").isoformat()[:7] != period:
                    raise ValueError
                amounts = tuple(Decimal(row[field]) for field in FIELDS)
                if any(not n.is_finite() or n < 0 or n != round(n, 2) for n in amounts):
                    raise ValueError
                if period in months or None in row:
                    raise ValueError
                months[period] = amounts
            except (ValueError, TypeError, InvalidOperation):
                raise ValueError(f"{path}:{line}: invalid or duplicate row") from None
    if not months:
        raise ValueError(f"{path}: no monthly data")
    return months


def pnl(amounts):
    revenue, variable_costs, fixed_expenses = amounts
    contribution = revenue - variable_costs
    return revenue, variable_costs, contribution, fixed_expenses, contribution - fixed_expenses


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("budget")
    parser.add_argument("actual")
    parser.add_argument("output")
    args = parser.parse_args()
    try:
        budget = read_months(args.budget)
        actual = read_months(args.actual)
        if budget.keys() != actual.keys():
            raise ValueError("Budget and actual must cover the same months")
    except (OSError, ValueError) as error:
        parser.error(str(error))
    workbook = Workbook()
    sheet = workbook.active
    sheet.title = "Budget vs Actual"
    sheet.append(("Month", "Line item", "Budget (MXN)", "Actual (MXN)", "Favorable variance (MXN)"))
    items = ("Revenue", "Variable costs", "Contribution", "Fixed expenses", "Operating profit")
    for period in sorted(budget):
        for item, planned, observed in zip(items, pnl(budget[period]), pnl(actual[period])):
            variance = planned - observed if item in {"Variable costs", "Fixed expenses"} else observed - planned
            sheet.append((period, item, planned, observed, variance))
    for row in sheet.iter_rows(min_row=2, min_col=3):
        for cell in row:
            cell.number_format = "#,##0.00"
    for cell in sheet[1]:
        cell.font = Font(bold=True)
    for column, width in zip("ABCDE", (13, 23, 19, 19, 30)):
        sheet.column_dimensions[column].width = width
    sheet.freeze_panes = "C2"
    sheet.auto_filter.ref = sheet.dimensions
    workbook.save(args.output)


if __name__ == "__main__":
    main()
