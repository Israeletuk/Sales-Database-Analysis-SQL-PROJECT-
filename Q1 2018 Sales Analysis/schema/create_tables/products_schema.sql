CREATE TABLE products (
  ProductID INT NOT NULL,
  ProductName varchar(40) DEFAULT NULL,
  Price decimal(10,4) DEFAULT NULL,
  CategoryID int DEFAULT NULL,
  Class varchar(30) DEFAULT NULL,
  ModifyDate date DEFAULT NULL,
  Resistant varchar(30) DEFAULT NULL,
  IsAllergic varchar(30) DEFAULT NULL,
  VitalityDays int DEFAULT NULL,
  PRIMARY KEY (ProductID)
);