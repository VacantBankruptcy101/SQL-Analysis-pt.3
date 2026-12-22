SELECT
    COUNT(*) AS Total_Records
FROM Invoice
WHERE BillingCountry IN ('Brazil', 'Canada', 'India');
-- Total records: 104
