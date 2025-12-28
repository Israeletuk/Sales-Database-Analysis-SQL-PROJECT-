-- Top products by revenue
SELECT
  ProductID,
  SUM(Quantity) AS units_sold,
  SUM(TotalPrice) AS revenue
FROM q1sales
GROUP BY ProductID
ORDER BY revenue DESC
LIMIT 20;

-- Top products by orders
SELECT
  ProductID,
  SUM(Quantity) AS units_sold,
  SUM(TotalPrice) AS revenue
FROM q1sales
GROUP BY ProductID
ORDER BY units_sold DESC
LIMIT 20;

-- Monthly orders trend (Q1 2018)
SELECT
  DATE_FORMAT(SalesDate, '%Y-%m') AS month,
  SUM(Quantity) AS total_orders
FROM q1sales
GROUP BY month
ORDER BY month;