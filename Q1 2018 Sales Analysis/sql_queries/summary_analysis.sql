-- Q1 2018 SALES SUMMARY

SELECT
    'Q1 2018' AS Period,

    /* Volume */
    COUNT(*) AS TotalOrders,
    COUNT(DISTINCT s.CustomerID) AS TotalCustomers,

    /* Revenue */
    ROUND(SUM(s.Quantity * p.Price * (1 - s.Discount)),2) AS TotalRevenue,
    ROUND(SUM(s.Quantity * p.Price * (1 - s.Discount)) / COUNT(*),2) AS AvgOrderValue,
    ROUND(SUM(s.Quantity * p.Price * (1 - s.Discount)) / 3,2) AS AvgMonthlyRevenue,

    /* Consistent Customers */
    (
        SELECT COUNT(*)
        FROM (
            SELECT CustomerID
            FROM sales
            WHERE SalesDate BETWEEN '2018-01-01' AND '2018-03-31'
            GROUP BY CustomerID
            HAVING COUNT(DISTINCT MONTH(SalesDate)) = 3
        ) cc
    ) AS ConsistentCustomers,

    /* Best Customer */
    (
        SELECT CONCAT (c.FirstName, ' ', c.LastName, ' ', '(', p2.ProductID, ')' ) BestCustomer
        FROM q1sales s2
        JOIN customers c ON s2.CustomerID = c.CustomerID
        JOIN products p2 ON s2.ProductID = p2.ProductID
        GROUP BY BestCustomer
        ORDER BY SUM(s2.Quantity * p2.Price * (1 - s2.Discount)) DESC
        LIMIT 1
    ) AS BestCustomer,

    /* Top Product */
    (
        SELECT CONCAT (pr.ProductName, ' ', '(', pr.ProductID, ')' ) TopProduct
        FROM q1sales s3
        JOIN products pr ON s3.ProductID = pr.ProductID
        GROUP BY TopProduct
        ORDER BY SUM(s3.Quantity * pr.Price * (1 - s3.Discount)) DESC
        LIMIT 1
    ) AS TopProduct,

    /* Top Region (City) */
    (
        SELECT CONCAT (k.CityName, ' ', '(', c.CityID, ')' ) City
        FROM q1sales s4
        JOIN customers c ON s4.CustomerID = c.CustomerID
        JOIN products p4 ON s4.ProductID = p4.ProductID
        JOIN Cities k ON k.CityID = c.CityID
        GROUP BY City
        ORDER BY SUM(s4.Quantity * p4.Price * (1 - s4.Discount)) DESC
        LIMIT 1
    ) AS TopRegion

FROM q1sales s
JOIN products p ON s.ProductID = p.ProductID;
