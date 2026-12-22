# Analysis Notes — Competency 3 Summative Assessment

Five SQL inquiries (sections 2, 3, 4, 4-1, and 5) against the `Invoice` table, from *Competency 3 Summative Assessment* (Daniel Fowler, August 11–13, 2026). Each query is documented as typed text plus a screenshot of the query and its result grid.

## Findings by query

1. **First 10 invoices with song counts.** `Total / 0.99 AS Number_of_Songs` converts each total into items at $0.99 per song. Invoices 1–10 (January–February 2009) hold 1 to 14 songs, 50 in total, billed across Germany, Norway, Belgium, Canada, the USA, France, and Ireland. The two $5.94 invoices display as **6.000000000000001** songs — a floating-point artifact that `ROUND(Total / 0.99)` would clean up.
2. **Small invoices, most recent first.** `WHERE Total BETWEEN 0.99 AND 1.98 ORDER BY InvoiceDate DESC` isolates one- and two-song purchases. The most recent visible are two December 4, 2013 invoices (Reno, NV, and Boston, MA, two songs each); the 15 visible rows span July–December 2013 and nine countries, so small purchases persisted to the end of the data period. The screenshot truncates the grid, so the full count of small invoices is not shown.
3. **Brazil, Canada, and India.** `WHERE BillingCountry IN ('Brazil', 'Canada', 'India')` returns invoices from Edmonton, Halifax, Vancouver, Toronto, Ottawa, Winnipeg, and Yellowknife (Canada); São Paulo, Rio de Janeiro, and Brasília (Brazil); and Bangalore (India, both visible rows from Customer 59). Visible totals run $0.99–$13.86 (1–14 songs). The screenshot shows 20 rows and truncates the rest.
4. **Count of those records.** `COUNT(*)` with the same `IN` filter returns **104 records** — the three countries together account for a substantial block of the table.
5. **California sales.** `SUM(Total)` with `WHERE BillingState = 'CA'` and `GROUP BY BillingState` returns **$115.86**. Note that $115.86 is not an exact multiple of $0.99 (117 songs would be $115.83), so California totals include amounts that are not pure $0.99-per-song pricing, or rounding differences accumulated across invoices.

## Observations and limitations

- The derived `Number_of_Songs` column assumes every invoice total is a whole multiple of $0.99. That holds for every visible row in sections 2–4, but the California sum shows it does not hold exactly in aggregate, so song counts derived this way should be treated as estimates unless verified against line items.
- Sections 2 and 3's screenshots omit the standalone `Total` column that the typed query includes, so the grids show song counts without the underlying totals; section 4's screenshot includes both.
- `LIMIT 10` without `ORDER BY` (section 2) does not guarantee which rows return; the result happened to be invoices 1–10 in order.
- Documentation inconsistencies: the typed header credits "Daniel Clayton Fowler," dated 08/13/2026, while the screenshot header reads "Daniel Fowler," 08/11/2026. Postal codes also render inconsistently (Edmonton as "T6G 2C7" in section 2 and "T6G2C7" in section 4; Boston's ZIP loses its leading zero as 2113), which matters if postal codes are ever used as join or grouping keys.
- Results are transcribed from screenshots; the full table was not available, and the section 3 and 4 grids are truncated, so full distributions cannot be recomputed from the document alone.

Full write-up: `../research-paper.md` / `../dataAnalysis.docx` (APA 7th edition).
