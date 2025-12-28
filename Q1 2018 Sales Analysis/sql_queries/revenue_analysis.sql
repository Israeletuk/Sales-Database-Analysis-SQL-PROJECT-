-- Monthly revenue trend (Q1 2018)
SELECT
  DATE_FORMAT(SalesDate, '%Y-%m') AS SalesMonth,
  SUM(TotalPrice) AS TotalRevenue
FROM q1sales
GROUP BY salesmonth
ORDER BY salesmonth;

-- Revenue by region
SELECT
        k.CityName AS City,
        c.CityID,
    ROUND(
        SUM(s.Quantity * p.Price * (1 - s.Discount)),
        2
    ) AS TotalRevenue
FROM q1sales s
JOIN customers c
    ON s.CustomerID = c.CustomerID
JOIN products p
    ON s.ProductID = p.ProductID
JOIN cities k
    ON k.CityID = c.CityID
WHERE s.SalesDate BETWEEN '2018-01-01' AND '2018-03-31'
GROUP BY
    c.CityID,
    k.CityName
ORDER BY TotalRevenue DESC;

