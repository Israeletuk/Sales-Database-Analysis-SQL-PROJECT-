CREATE TABLE sales (
  SalesID INT NOT NULL,
  SalesPersonID int DEFAULT NULL,
  CustomerID int DEFAULT NULL,
  ProductID int DEFAULT NULL,
  Quantity int DEFAULT NULL,
  Discount decimal(7,3) DEFAULT NULL,
  TotalPrice decimal(10,4) DEFAULT NULL,
  SalesDate date DEFAULT NULL,
  TransactionNumber varchar(60) DEFAULT NULL,
  PRIMARY KEY (SalesID)
);