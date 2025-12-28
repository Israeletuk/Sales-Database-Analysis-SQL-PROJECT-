-- Monthly revenue trend (Q1 2018)

SELECT
  DATE_FORMAT(SalesDate, '%Y-%m') AS SalesMonth,
  SUM(TotalPrice) AS TotalRevenue
FROM q1sales
GROUP BY SalesMonth;

-- Revenue by region
SELECT
k.cityname City,
k.CityID,
SUM(s.TotalPrice) TotalRevenue
FROM q1sales s
JOIN customers c ON  s.customerid = c.CustomerID
JOIN cities k ON c.CityID
GROUP BY CityID
ORDER BY TotalRevenue DESC;