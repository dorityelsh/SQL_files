----CHAPTER 2---- WHERE

----1----

SELECT FirstName, LastName
FROM Employees
WHERE EmployeeID=3

----2----

SELECT ProductName, UnitPrice
FROM Products
WHERE ProductID=4 

----3----

SELECT ProductID, ProductName, UnitPrice
FROM Products
WHERE UnitPrice>20
ORDER BY UnitPrice

----4----

SELECT FirstName+' '+ LastName "full name", BirthDate, ReportsTo
FROM Employees
WHERE EmployeeID=8

----5----

SELECT EmployeeID, FirstName+' '+ LastName "full name", BirthDate
FROM Employees
WHERE city = 'London' 

----6----

SELECT *
FROM Products
WHERE UnitPrice<50 OR UnitPrice>100

-- SELECT * FROM Products WHERE UnitPrice NOT BETWEEN 50 AND 100

----7----

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice between 21.35 and 43.9 
ORDER BY UnitPrice DESC

----8----

SELECT EmployeeID, LastName, HireDate
FROM Employees
WHERE City='London' OR City='TACOMA' -- WHERE City IN ('London', 'Tacoma') 

----9----

SELECT EmployeeID, LastName, BirthDate
FROM Employees
WHERE EmployeeID IN (1,2,5)

----10----
SELECT FirstName, LastName, BirthDate
FROM Employees
WHERE EmployeeID not in (7,5,4)

----11----

SELECT ProductID, ProductName, CategoryID
FROM Products
WHERE CategoryID NOT IN (1,2,7)
ORDER BY CategoryID

----12----

SELECT FirstName, Region
FROM Employees
WHERE Region is null 

----13----

SELECT top 3 ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC

----14----

SELECT orderid, OrderDate, RequiredDate
FROM orders
WHERE RequiredDate > '1996-10-31'

----15----

SELECT EmployeeID, LastName, ReportsTo
FROM Employees
WHERE ReportsTo IS NOT NULL
ORDER BY EmployeeID

----16----

SELECT *
FROM Categories
WHERE CategoryName LIKE '%o%'

----17----

SELECT CompanyName, Country
FROM Customers
WHERE CompanyName LIKE '%a' 

----18----

SELECT ProductName, CategoryID
FROM Products
WHERE ProductName LIKE '%a_' 

----19----

SELECT OrderID, CustomerID, EmployeeID
FROM Orders
WHERE OrderDate BETWEEN '1997-04-01' AND '1997-05-31'
ORDER BY OrderDate, CustomerID DESC 

----20----

SELECT CustomerID, CompanyName, Country, Phone, Region
FROM Customers
WHERE Country LIKE 'G%' OR Country LIKE 'M%' OR Country LIKE 'F%'
AND Region IS NULL 

----21----

SELECT EmployeeID, LastName+' '+FirstName "FULL NAME", BirthDate, Country
FROM Employees
WHERE LastName LIKE '%K%' OR LastName LIKE '%D%'
OR YEAR(BirthDate)=1963

----22----

SELECT ProductName, UnitPrice, SupplierID
FROM Products
WHERE UnitPrice>30 
AND SupplierID IN (1,3)

----23----

SELECT OrderID, EmployeeID, OrderDate, RequiredDate,ShipName 
FROM Orders
WHERE EmployeeID = 7 
AND ShipName IN ('QUICK-Stop','Du mondE entiEr','Eastern Connection')
AND orderDate + 20 < requireddate 

----24----

SELECT ProductID, ProductName
FROM Products
WHERE (SupplierID IN (21,8,16)
OR UnitPrice<10)
AND UnitsInStock NOT BETWEEN 10 AND 100
ORDER BY UnitPrice