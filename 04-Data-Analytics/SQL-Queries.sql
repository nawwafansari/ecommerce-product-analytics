# SQL Queries – E-commerce Product Analytics & Customer Retention

```sql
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
- One row represents a product line, not a complete customer purchase.
- Count DISTINCT InvoiceNo per CustomerID when measuring purchases.
- Repeat customer = customer with at least two distinct invoices.
- Revenue represents gross positive-sales revenue.
- Cancellation reversals have not been reconciled.
- These queries are written for SQL Server and have not been
  executed or validated in Microsoft SQL Server.
*/


/* =========================================================
   1. DATASET VERIFICATION
   Check rows, customers, invoices and transaction dates.
   ========================================================= */

SELECT
    COUNT(*) AS transaction_line_rows,
    COUNT(DISTINCT CustomerID) AS identifiable_customers,
    COUNT(DISTINCT InvoiceNo) AS distinct_invoices,
    MIN(InvoiceDate) AS first_transaction_date,
    MAX(InvoiceDate) AS last_transaction_date
FROM dbo.online_retail_cleaned;


/* =========================================================
   2. MISSING VALUE CHECKS
   Check missing values in important fields.
   ========================================================= */

SELECT
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END)
        AS missing_customer_ids,

    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END)
        AS missing_invoice_numbers,

    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END)
        AS missing_invoice_dates,

    SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END)
        AS missing_stock_codes,

    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END)
        AS missing_quantities,

    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END)
        AS missing_unit_prices

FROM dbo.online_retail_cleaned;


/* =========================================================
   3. CUSTOMER PURCHASE COUNTS
   Count distinct invoices for each identifiable customer.
   ========================================================= */

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS total_invoices
FROM dbo.online_retail_cleaned
WHERE CustomerID IS NOT NULL
  AND InvoiceNo IS NOT NULL
GROUP BY CustomerID
ORDER BY total_invoices DESC;


/* =========================================================
   4. ONE-TIME VS REPEAT CUSTOMER SPLIT
   One-time = 1 invoice.
   Repeat = 2 or more invoices.
   ========================================================= */

WITH CustomerPurchases AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_invoices
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    CASE
        WHEN total_invoices = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,

    COUNT(*) AS customer_count,

    CAST(
        COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM CustomerPurchases), 0)
        AS DECIMAL(10,2)
    ) AS customer_percentage

FROM CustomerPurchases
GROUP BY
    CASE
        WHEN total_invoices = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END;


/* =========================================================
   5. REPEAT PURCHASE RATE
   Calculate the percentage of customers with 2+ invoices.
   ========================================================= */

WITH CustomerPurchases AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_invoices
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE WHEN total_invoices >= 2 THEN 1 ELSE 0 END
    ) AS repeat_customers,

    CAST(
        SUM(CASE WHEN total_invoices >= 2 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS repeat_purchase_rate_percentage

FROM CustomerPurchases;


/* =========================================================
   6. AVERAGE AND MEDIAN INVOICES PER CUSTOMER
   Calculate invoice frequency at customer level.
   ========================================================= */

WITH CustomerPurchases AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_invoices
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo IS NOT NULL
    GROUP BY CustomerID
),
FrequencyStats AS (
    SELECT
        AVG(CAST(total_invoices AS DECIMAL(18,2)))
            OVER () AS average_invoices,

        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY total_invoices)
            OVER () AS median_invoices

    FROM CustomerPurchases
)
SELECT DISTINCT
    CAST(average_invoices AS DECIMAL(10,2))
        AS average_invoices_per_customer,

    CAST(median_invoices AS DECIMAL(10,2))
        AS median_invoices_per_customer

FROM FrequencyStats;


/* =========================================================
   7. REVENUE BY CUSTOMER TYPE
   Compare gross positive-sales revenue from one-time
   and repeat customers.
   ========================================================= */

WITH CustomerTypes AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_invoices
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo IS NOT NULL
    GROUP BY CustomerID
),
CustomerRevenue AS (
    SELECT
        CustomerID,
        SUM(Revenue) AS gross_positive_sales_revenue
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
),
RevenueByType AS (
    SELECT
        CASE
            WHEN CT.total_invoices = 1 THEN 'One-time Customer'
            ELSE 'Repeat Customer'
        END AS customer_type,

        SUM(CR.gross_positive_sales_revenue)
            AS gross_positive_sales_revenue

    FROM CustomerTypes CT
    INNER JOIN CustomerRevenue CR
        ON CT.CustomerID = CR.CustomerID

    GROUP BY
        CASE
            WHEN CT.total_invoices = 1 THEN 'One-time Customer'
            ELSE 'Repeat Customer'
        END
)
SELECT
    customer_type,

    CAST(gross_positive_sales_revenue AS DECIMAL(18,2))
        AS gross_positive_sales_revenue,

    CAST(
        gross_positive_sales_revenue * 100.0 /
        NULLIF(SUM(gross_positive_sales_revenue) OVER (), 0)
        AS DECIMAL(10,2)
    ) AS revenue_percentage

FROM RevenueByType;


/* =========================================================
   8. MONTHLY CUSTOMER ACTIVITY
   Analyse monthly invoices, customers and gross revenue.
   ========================================================= */

SELECT
    YEAR(InvoiceDate) AS activity_year,
    MONTH(InvoiceDate) AS activity_month,

    COUNT(DISTINCT InvoiceNo) AS total_invoices,

    COUNT(DISTINCT CustomerID) AS active_customers,

    CAST(SUM(Revenue) AS DECIMAL(18,2))
        AS gross_positive_sales_revenue

FROM dbo.online_retail_cleaned
WHERE InvoiceDate IS NOT NULL
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    activity_year,
    activity_month;


/* =========================================================
   9. CUSTOMER-LEVEL SUMMARY
   Summarise purchase frequency, dates and revenue
   for each identifiable customer.
   ========================================================= */

WITH CustomerPurchases AS (
    SELECT
        CustomerID,

        COUNT(DISTINCT InvoiceNo) AS total_invoices,

        MIN(InvoiceDate) AS first_purchase_date,

        MAX(InvoiceDate) AS last_purchase_date,

        SUM(Revenue) AS gross_positive_sales_revenue

    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    CustomerID,
    total_invoices,
    first_purchase_date,
    last_purchase_date,

    CASE
        WHEN total_invoices = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,

    CAST(gross_positive_sales_revenue AS DECIMAL(18,2))
        AS gross_positive_sales_revenue

FROM CustomerPurchases
ORDER BY total_invoices DESC;


/* =========================================================
   10. FIRST-PURCHASE COHORT ANALYSIS
   Group customers by the month of their first invoice.
   Show how many became repeat customers during the
   full observation period.
   ========================================================= */

WITH CustomerFirstPurchase AS (
    SELECT
        CustomerID,
        MIN(InvoiceDate) AS first_purchase_date
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo IS NOT NULL
    GROUP BY CustomerID
),
CustomerPurchaseCounts AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_invoices
    FROM dbo.online_retail_cleaned
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo IS NOT NULL
    GROUP BY CustomerID
),
CustomerCohorts AS (
    SELECT
        CFP.CustomerID,
        DATEFROMPARTS(
            YEAR(CFP.first_purchase_date),
            MONTH(CFP.first_purchase_date),
            1
        ) AS cohort_month,

        CPC.total_invoices

    FROM CustomerFirstPurchase CFP
    INNER JOIN CustomerPurchaseCounts CPC
        ON CFP.CustomerID = CPC.CustomerID
)
SELECT
    cohort_month,

    COUNT(*) AS cohort_customers,

    SUM(
        CASE WHEN total_invoices >= 2 THEN 1 ELSE 0 END
    ) AS repeat_customers,

    CAST(
        SUM(CASE WHEN total_invoices >= 2 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS repeat_customer_percentage

FROM CustomerCohorts
GROUP BY cohort_month
ORDER BY cohort_month;
```

