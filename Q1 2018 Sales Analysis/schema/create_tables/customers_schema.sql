CREATE TABLE customers (
  CustomerID INT NOT NULL,
  FirstName varchar(20) DEFAULT NULL,
  MiddleInitial varchar(20) DEFAULT NULL,
  LastName varchar(20) DEFAULT NULL,
  CityID int DEFAULT NULL,
  Address varchar(50) DEFAULT NULL,
  PRIMARY KEY (CustomerID)
);