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
WHERE Total BETWEEN 0.99 AND 1.98
ORDER BY InvoiceDate DESC;
