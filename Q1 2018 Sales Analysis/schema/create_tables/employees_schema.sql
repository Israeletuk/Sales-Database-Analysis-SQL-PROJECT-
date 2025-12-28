CREATE TABLE employees (
  EmployeeID INT NOT NULL,
  FirstName varchar(50) DEFAULT NULL,
  MiddleInitial varchar(5) DEFAULT NULL,
  LastName varchar(50) DEFAULT NULL,
  BirthDate date DEFAULT NULL,
  Gender char(1) DEFAULT NULL,
  CityID int DEFAULT NULL,
  HireDate date DEFAULT NULL,
  PRIMARY KEY (EmployeeID)
);