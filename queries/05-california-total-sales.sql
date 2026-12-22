SELECT
    BillingState,
    SUM(Total) AS Total_Sales
FROM Invoice
WHERE BillingState = 'CA'
GROUP BY BillingState;
-- Total sales in California: 115.86
