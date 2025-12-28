-- Top customers by revenue
SELECT
  CONCAT(c.Firstname, ' ', LastName) CustomerName,
  c. CustomerID,
  SUM(s.TotalPrice) AS TotalSpent
FROM q1sales s INNER JOIN customers c
ON s.CustomerID = c.CustomerID
GROUP BY CustomerID
ORDER BY TotalSpent DESC
LIMIT 20;

-- Top customers by orders
SELECT
  CONCAT(c.Firstname, ' ', LastName) CustomerName,
  c.CustomerID,
  COUNT(*) AS total_orders
FROM q1sales s INNER JOIN customers c
ON c.CustomerID = s.CustomerID
GROUP BY CustomerID
ORDER BY total_orders DESC
LIMIT 20;

-- Most consistent customers 
SELECT
    CONCAT(c.Firstname, ' ', LastName) CustomerName,
    s.CustomerID,
    COUNT(DISTINCT MONTH(s.SalesDate)) AS ActiveMonths,
    COUNT(*) AS TotalOrders,
    SUM(s.Quantity * p.Price * (1 - s.Discount)) AS TotalRevenue
FROM q1sales s
JOIN products p ON s.ProductID = p.ProductID
JOIN customers c ON c.customerID = s.CustomerID
WHERE s.SalesDate BETWEEN '2018-01-01' AND '2018-03-31'
GROUP BY s.CustomerID
HAVING COUNT(DISTINCT MONTH(s.SalesDate)) = 3
ORDER BY ActiveMonths, TotalOrders, TotalRevenue DESC
LIMIT 20;