--Chinook DataSet

--Problem 1: Revenue per Country
SELECT
    Customer.Country,
    SUM(Invoice.Total) AS Total_Revenue
FROM Customer
INNER JOIN Invoice
    ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.Country
ORDER BY Total_Revenue DESC;

--Problem 2: Employee Sales
SELECT
    Employee.FirstName,
    Employee.LastName,
    SUM(Invoice.Total) AS Total_Sales
FROM Employee
INNER JOIN Customer
    ON Employee.EmployeeId = Customer.SupportRepId
INNER JOIN Invoice
    ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Employee.EmployeeId
ORDER BY Total_Sales DESC;

--Problem 3: Invoice Sales
SELECT
    InvoiceDate,
    SUM(Total) AS Total_Sales
FROM Invoice
WHERE InvoiceDate LIKE '2013%'
GROUP BY InvoiceDate
ORDER BY Total_Sales DESC;

--Problem 4: Revenue per Genre
SELECT
    Genre.Name AS Genre,
    SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity) AS Total_Revenue
FROM Genre
INNER JOIN Track
    ON Genre.GenreId = Track.GenreId
INNER JOIN InvoiceLine
    ON Track.TrackId = InvoiceLine.TrackId
GROUP BY Genre.Name
ORDER BY Total_Revenue DESC;

--Problem 5 : Average invoice per country
WITH CountryAverages AS
(
    SELECT
        Customer.Country,
        AVG(Invoice.Total) AS Average_Invoice
    FROM Customer
    INNER JOIN Invoice
        ON Customer.CustomerId = Invoice.CustomerId
    GROUP BY Customer.Country
)
SELECT
    Country,
    Average_Invoice
FROM CountryAverages
ORDER BY Average_Invoice DESC;
