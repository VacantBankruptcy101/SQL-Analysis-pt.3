/*
============================================================
        HEADER: Inquiries & SQL
============================================================
        CREATED BY: Daniel Fowler
        CREATE DATE: 08/11/2026
        DESCRIPTION: Competency 3 Summative Assessment
============================================================
*/
SELECT
    InvoiceId,
    CustomerId,
    InvoiceDate,
    BillingCity,
    BillingState,
    BillingCountry,
    BillingPostalCode,
    Total,
    Total / 0.99 AS Number_of_Songs
FROM Invoice
LIMIT 10;
