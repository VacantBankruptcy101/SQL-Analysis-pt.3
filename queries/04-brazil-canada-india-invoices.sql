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
WHERE BillingCountry IN ('Brazil', 'Canada', 'India');
