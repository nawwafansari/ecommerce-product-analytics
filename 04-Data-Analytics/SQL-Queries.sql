/*
PROJECT: E-commerce Product Analytics & Customer Retention
FILE: SQL-Queries.sql
DIALECT: Microsoft SQL Server (T-SQL)

EXPECTED TABLE:
    dbo.online_retail_cleaned

EXPECTED COLUMNS:
    InvoiceNo, StockCode, Description, Quantity, InvoiceDate,
    UnitPrice, CustomerID, Country, Revenue

IMPORTANT:
- Import the cleaned CSV into SQL Server and name the table dbo.online_retail_cleaned.
- InvoiceNo is text. CustomerID should be numeric; InvoiceDate should be date/datetime.
- One row is a product line, not a whole customer purchase.
- Count DISTINCT InvoiceNo per CustomerID when measuring purchases.
- These queries analyse the supplied positive-sales dataset. Cancellation reversals
  have not yet been reconciled, so revenue is gross positive-sales revenue.
*/

-- 1. Check the imported dataset
SELECT
    COUNT(*) AS transaction_line_rows,
    COUNT(DISTINCT CustomerID) AS identifiable_customers,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    MIN(InvoiceDate) AS first_transaction_date,
    MAX(InvoiceDate) AS last_transaction_date
FROM dbo.online_retail_cleaned;


-- 2. Check missing values in key fields
SELECT
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS missing_customer_ids,
    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS missing_invoice_numbers,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS missing_invoice_dates,
