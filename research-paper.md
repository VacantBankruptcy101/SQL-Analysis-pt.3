# Counting Songs and Mapping Sales: A SQL Analysis of Invoice Size, Geography, and Regional Revenue

Daniel Fowler

December 22, 2026

## Abstract

This paper documents a SQL analysis of an invoice table conducted for a Competency 3 Summative Assessment. Five queries were used: a limited retrieval with a derived column converting invoice totals into song counts, a date-ordered filter for small invoices, a country-list filter for Brazil, Canada, and India, a count of the filtered records, and a grouped sum of sales for California. The first 10 invoices held between 1 and 14 songs each, 50 songs in total, although six-song invoices displayed as 6.000000000000001 because of floating-point arithmetic. Small invoices of one or two songs persisted through December 2013, the end of the visible data period. Invoices billed in Brazil, Canada, or India numbered 104 records, and total sales billed in California were $115.86. The results show how derived columns, range and list filters, and aggregate functions together turn a transaction table into statements about product size, market geography, and regional revenue, while also exposing the rounding and data-consistency checks such statements require.

*Keywords:* aggregate functions, derived columns, floating-point rounding, invoice analysis, SQL

## Counting Songs and Mapping Sales: A SQL Analysis of Invoice Size, Geography, and Regional Revenue

A transaction table records amounts, but analysis usually wants quantities, places, and totals. The Competency 3 Summative Assessment examined here used five SQL queries against an `Invoice` table to make those conversions: dividing each invoice total by a $0.99 unit price to estimate songs per invoice, filtering by amount range and by country list, counting the filtered records, and summing sales for one state. In SQL, a SELECT statement supports each step, computing derived values in its column list, restricting rows with a WHERE clause, ordering them with ORDER BY, bounding them with LIMIT, and reducing them to single values with aggregate functions such as COUNT and SUM (SQLite Consortium, n.d.). This paper documents what the five inquiries found.

## Method

The source document, *Competency 3 Summative Assessment* (Fowler, 2026), records five numbered inquiries (sections 2, 3, 4, 4-1, and 5), each as typed SQL followed by a screenshot of the query and its result grid. All five read from the `Invoice` table. The first selected invoice, customer, date, and billing fields for 10 invoices, adding `Total / 0.99 AS Number_of_Songs`. The second applied the same column list with `WHERE Total BETWEEN 0.99 AND 1.98` and `ORDER BY InvoiceDate DESC`. The third filtered with `WHERE BillingCountry IN ('Brazil', 'Canada', 'India')`, and the fourth counted those records with `COUNT(*)`. The fifth returned `SUM(Total)` as Total_Sales where the billing state equaled 'CA', grouped by billing state. Results were transcribed from the screenshots; the small-invoice and three-country grids are truncated in their screenshots at 15 and 20 visible rows, and the full table was not available for independent recomputation.

## Results

Table 1 summarizes the five inquiries. The first 10 invoices, dated January 1 to February 3, 2009, and billed in Germany, Norway, Belgium, Canada, the United States, France, and Ireland, held from 1 song (Invoice 6, Frankfurt) to 14 songs (Invoice 5, Boston), totaling 50 songs. Two invoices of $5.94, from Brussels and Dublin, displayed a song count of 6.000000000000001 rather than 6, a floating-point representation artifact in the division.

**Table 1**

*Five SQL Inquiries Against the Invoice Table and Their Results*

| Inquiry | Technique | Result |
| --- | --- | --- |
| Show 10 invoices with song counts | `Total / 0.99`, `LIMIT 10` | 1–14 songs per invoice, 50 total |
| Small invoices, recent first | `BETWEEN 0.99 AND 1.98`, `ORDER BY InvoiceDate DESC` | Latest from December 2013; 1–2 songs |
| Brazil, Canada, India invoices | `IN ('Brazil', 'Canada', 'India')` | 1–14 songs; cities from Yellowknife to Bangalore |
| Count those records | `COUNT(*)` with `IN` filter | 104 records |
| California total sales | `SUM(Total)`, `GROUP BY BillingState` | $115.86 |

The small-invoice query shows that one- and two-song purchases were not an early-period phenomenon. Ordered most recent first, its visible rows begin with two invoices from December 4, 2013 (Reno, Nevada, and Boston, Massachusetts, two songs each) and run back through November, October, September, August, and July 2013, covering the United States, France, Finland, Norway, the Czech Republic, Canada, Ireland, the Netherlands, and Hungary. Because the screenshot truncates the grid, the total number of small invoices cannot be stated, but their presence at the very end of the data period is unambiguous.

The country-list filter and its count describe the table's geography. Invoices billed in Brazil, Canada, or India number 104 records. The visible rows include Canadian cities from Edmonton, Halifax, and Yellowknife to Vancouver, Toronto, Ottawa, and Winnipeg; Brazilian cities São Paulo, Rio de Janeiro, and Brasília; and Bangalore, India, whose two visible invoices both belong to the same customer. Their totals run from $0.99 to $13.86, or 1 to 14 songs, the same size range as the opening sample. Finally, total sales billed in California sum to $115.86.

## Discussion

The assessment's central device, the derived `Number_of_Songs` column, converts money into merchandise, and it works because invoice totals in the visible data are whole multiples of the $0.99 unit price. Its one visible flaw is presentational: binary floating-point division renders some exact quotients with a trailing error, so a six-song invoice reports 6.000000000000001 songs. Rounding the derived column would remove the artifact, and any downstream use, such as averaging songs per invoice, should round or cast before aggregating, since the error, though tiny, signals that the column is an estimate derived from price rather than a counted quantity. The California result reinforces that caution from the other direction: $115.86 is not an exact multiple of $0.99, since 117 songs would total $115.83, so at least some California invoice amounts depart from pure per-song pricing, whether through differently priced items, taxes, or accumulated rounding. Song counts inferred from totals are therefore reliable for the ordinary invoices shown, but not exact in aggregate.

Geographically, the 104 Brazil, Canada, and India records show that three countries account for a substantial block of the invoice table, with Canada represented by at least seven cities in the visible rows alone and India, in the visible rows, by a single repeat customer in Bangalore. That contrast, broad Canadian penetration against concentrated Indian purchasing, is the kind of pattern a country filter is designed to surface, although the truncated grid prevents exact per-country counts. The California sum, $115.86, likewise gives a regional revenue figure that a `GROUP BY` over all states could extend into a full regional ranking, with the caveat that billing state is NULL for most non-North-American invoices, so state-level grouping silently excludes international sales.

Two methodological limitations apply. First, `LIMIT 10` without `ORDER BY` does not guarantee which rows return, because row order is undefined without an ordering clause (SQLite Consortium, n.d.); the sample happened to be invoices 1 through 10, but the query does not promise that. Second, the evidence is screenshots rather than the database itself, so truncated grids cap what can be claimed: the count of small invoices and the per-country split of the 104 records remain unknown, and minor inconsistencies, such as postal codes rendering with and without spaces and Boston's ZIP code losing its leading zero, cannot be resolved from the document.

## Conclusion

Five queries converted an invoice table into a coherent description of a digital music business: invoices of 1 to 14 songs, small purchases continuing through December 2013, 104 invoices across Brazil, Canada, and India, and $115.86 in California sales. The derived song-count column is the analytical engine, and its floating-point blemish, together with the California sum's three-cent departure from exact per-song pricing, marks the boundary where a convenient estimate must be checked against line-item data. Used with that check, the combination of derived columns, range and list filters, and aggregates is sufficient to answer size, geography, and revenue questions from a single table.

## References

Fowler, D. (2026). *Competency 3 Summative Assessment* [Unpublished summative assessment document]. https://docs.google.com/document/d/1OTVWbEsQoRbgsLKuy7_3G3dKdxClg0Ngwurqm6hOTuk/edit?usp=sharing

SQLite Consortium. (n.d.). *SELECT*. https://system.data.sqlite.org/home/doc/8e13c43294410407/Doc/Extra/Core/lang_select.html
