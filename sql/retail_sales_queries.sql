-- Total sales revenue by year and month
SELECT 
    InvoiceYear,
    InvoiceMonth,
    SUM(TotalAmount) AS TotalSales
FROM retail_Sales_Analysis_table
GROUP BY InvoiceYear, InvoiceMonth
ORDER BY InvoiceYear, InvoiceMonth;



-- Products generating the highest revenue
SELECT 
    Description,
    SUM(TotalAmount) AS TotalRevenue
FROM retail_Sales_Analysis_table
GROUP BY Description
ORDER BY TotalRevenue DESC;



-- Countries contributing the most to total sales
SELECT 
    Country,
    SUM(TotalAmount) AS TotalSales
FROM retail_Sales_Analysis_table
GROUP BY Country
ORDER BY TotalSales DESC;
 
 
 
-- Top 10 customers by total purchase amount
SELECT 
    CustomerID,
    SUM(TotalAmount) AS TotalSpent
FROM retail_Sales_Analysis_table
GROUP BY CustomerID
ORDER BY TotalSpent DESC
LIMIT 10;



-- Average Order Value (AOV) per invoice
SELECT 
    AVG(InvoiceTotal) AS AOV
FROM (
    SELECT 
        InvoiceNo,
        SUM(TotalAmount) AS InvoiceTotal
    FROM retail_Sales_Analysis_table
    GROUP BY InvoiceNo
) t;



-- Products sold most frequently (by quantity)
SELECT 
    Description,
    SUM(Quantity) AS TotalQuantitySold
FROM retail_Sales_Analysis_table
GROUP BY Description
ORDER BY TotalQuantitySold DESC;



-- Sales performance by country and month
SELECT 
    Country,
    InvoiceMonthName,
    SUM(TotalAmount) AS TotalSales
FROM retail_Sales_Analysis_table
GROUP BY Country, InvoiceMonthName
ORDER BY Country, TotalSales DESC;




-- Invoices with the highest total sales amount
SELECT 
    InvoiceNo,
    SUM(TotalAmount) AS InvoiceSales
FROM retail_Sales_Analysis_table
GROUP BY InvoiceNo
ORDER BY InvoiceSales DESC;



-- Monthly sales trend 
SELECT 
    InvoiceYear,
    InvoiceMonth,
    SUM(TotalAmount) AS MonthlySales
FROM retail_Sales_Analysis_table
GROUP BY InvoiceYear, InvoiceMonth
ORDER BY InvoiceYear, InvoiceMonth;




-- Products with high quantity but low revenue
SELECT 
    Description,
    SUM(Quantity) AS TotalQuantity,
    SUM(TotalAmount) AS TotalRevenue
FROM retail_Sales_Analysis_table
GROUP BY Description
ORDER BY TotalQuantity DESC, TotalRevenue ASC;
