# SQL Analysis Pt. 3 — Competency 3 Summative Assessment

Portfolio showcase by **Daniel Fowler**, part three of the SQL analysis series.

This repository showcases the Competency 3 Summative Assessment: five SQL inquiries against an `Invoice` table, documented with the query text and a screenshot of each result grid, plus an APA 7th edition research paper documenting the key findings.

Source document: [Competency 3 Summative Assessment](https://docs.google.com/document/d/1OTVWbEsQoRbgsLKuy7_3G3dKdxClg0Ngwurqm6hOTuk/edit?usp=sharing) (created August 11–13, 2026).

## Key findings

| # | Inquiry | Technique | Result |
| --- | --- | --- | --- |
| 2 | Show 10 invoices with songs per invoice | `Total / 0.99 AS Number_of_Songs`, `LIMIT 10` | Invoices 1–10 hold 1–14 songs each, 50 songs in total; $5.94 invoices display as 6.000000000000001 songs (floating-point artifact) |
| 3 | Small invoices, most recent first | `WHERE Total BETWEEN 0.99 AND 1.98`, `ORDER BY InvoiceDate DESC` | Latest small invoices are from December 2013 (Reno and Boston, 2 songs each); the visible top 15 span July–December 2013 across 9 countries |
| 4 | Invoices billed in Brazil, Canada, or India | `WHERE BillingCountry IN (...)` | Visible rows run from Edmonton and Halifax to Bangalore, São Paulo, and Brasília, at 1–14 songs per invoice |
| 4-1 | How many such invoices? | `COUNT(*)` with `IN` filter | **104 records** |
| 5 | Total sales in California | `SUM(Total)`, `WHERE BillingState = 'CA'`, `GROUP BY` | **$115.86** |

The assessment's through-line is the derived column `Number_of_Songs` (Total ÷ $0.99): it turns invoice totals into item counts, showing that ordinary invoices hold between 1 and 14 songs, while the floating-point display of 6.000000000000001 for a six-song invoice shows why computed columns need rounding before they are reported.

## Contents

- `queries/` — the five SQL inquiries as runnable `.sql` files
- `data/` — the visible result grids transcribed to CSV
- `docs/analysis.md` — analysis notes, including limitations
- `research-paper.md` — APA 7th edition research paper documenting the key findings
- `dataAnalysis.docx` — the same paper as a formatted Word document

## Method

Each inquiry selects from the `Invoice` table (InvoiceId, CustomerId, InvoiceDate, billing city/state/country/postal code, Total), with `Total / 0.99 AS Number_of_Songs` converting each total into a song count at $0.99 per song. The queries progress from row retrieval and a derived column, through range and list filtering (`BETWEEN`, `IN`), to aggregation (`COUNT(*)`, `SUM(Total)` with `GROUP BY`). Results are transcribed from the document's screenshots; the section 3 and 4 grids are truncated in the screenshots at 15 and 20 visible rows respectively.
