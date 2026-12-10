# Project 11 | Supply Chain Analytics

This simulated procurement case uses PostgreSQL to measure supplier
delivery performance and prioritize open purchase orders.

## Run the analysis

Run each script separately in PostgreSQL. Both include their sample data.

- [Supplier OTIF](01_supplier_otif.sql) analyzes six orders with recorded
  receipts. An order meets OTIF when it arrives by the promised date
  and the received quantity meets or exceeds the ordered quantity.
- [Open order backlog](02_open_order_backlog.sql) reports unreceived
  quantities and due status as of January 16, 2026.

## Results

| Supplier | Orders analyzed | OTIF orders | OTIF |
| --- | ---: | ---: | ---: |
| Supplier A | 3 | 2 | 66.67% |
| Supplier B | 3 | 1 | 33.33% |

Supplier B had two short receipts. One of them was also late, so
the issue counts overlap. The backlog contains 400 pending units
across three orders. Escalate PO07 first in this case because 200
units are outstanding and the order is three days overdue.

The simulated samples illustrate order-level calculations. Supplier
performance over time would require a larger set of orders.
