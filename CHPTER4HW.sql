---CHAPTER 4 --- JOIN

----1----

SELECT ProductName, CategoryName 
FROM Products P JOIN Categories C
ON P.CategoryID = C.CategoryID

----2----

SELECT ProductName, CompanyName
FROM Products P JOIN Suppliers S
ON P.SupplierID = S.SupplierID

----3----

SELECT OrderID, CompanyName
FROM Orders O JOIN Customers C
ON O.CustomerID = C.CustomerID
WHERE CompanyName LIKE 'A%'

----4----

SELECT RegionDescription, TerritoryDescription
FROM Region R JOIN Territories T
ON R.RegionID = T.RegionID

----5----

SELECT ProductName, UnitPrice, CategoryName
FROM Products P JOIN Categories C
ON P.CategoryID = C.CategoryID
WHERE UnitPrice > 50 

----6----

SELECT ProductID, UnitPrice, SupplierID , CategoryName
FROM Products P JOIN Categories C
ON P.CategoryID = C.CategoryID
WHERE SupplierID=3 

----7----

SELECT ProductID, UnitPrice, SupplierID , CategoryName
FROM Products P JOIN Categories C
ON P.CategoryID = C.CategoryID
WHERE CategoryName LIKE '%A%' 

----8----

SELECT ProductName, CategoryName, CompanyName
FROM Products P 
	JOIN Categories C
ON P.CategoryID = C.CategoryID
	JOIN Suppliers S 
ON P.SupplierID = S.SupplierID

----9----

SELECT ProductName, Description, City
FROM Products P 
	JOIN Categories C 
ON P.CategoryID = C.CategoryID 
	JOIN Suppliers S 
ON P.SupplierID = S.SupplierID
WHERE S.City IN ('London' , 'Tokyo') 

----10----

SELECT ProductID, Description, Country
FROM Products P 
	JOIN Categories C 
ON P.CategoryID = C.CategoryID
	JOIN Suppliers S 
ON P.SupplierID = S. SupplierID
WHERE Country LIKE 'A%'

----11----

SELECT CompanyName , OrderID
FROM Customers C LEFT JOIN Orders O 
ON C.CustomerID = O.CustomerID

----12----

SELECT OrderID, OrderDate, ShipAddress, C.CustomerID, CompanyName, Phone
FROM Orders O JOIN Customers C 
ON O.CustomerID = C.CustomerID
WHERE YEAR(OrderDate) = '1996' 
AND C.CustomerID LIKE 'C%' OR C.CustomerID LIKE 'A%'

----13----

SELECT OrderID, OrderDate, ShipAddress, C.CustomerID , CompanyName COPMANE, Phone CUSPH, FirstName EMPNAME , LastName EMPLAST
FROM Orders O 
	JOIN Customers C 
ON O.CustomerID = C.CustomerID
	JOIN Employees E 
ON E.EmployeeID = O.EmployeeID
WHERE YEAR(OrderDate) = '1996' 
AND C.CustomerID LIKE 'C%' OR C.CustomerID LIKE 'A%'
ORDER BY O.OrderDate DESC

----14----

--A. 

SELECT emp.lastName AS employee  , MANGER.lastName manager
FROM Employees EMP JOIN Employees MANGER
ON EMP.ReportsTo = MANGER.EmployeeID

--B. 

SELECT emp.lastName AS employee  , MANGER.lastName manager
FROM Employees EMP LEFT JOIN Employees MANGER
ON EMP.ReportsTo = MANGER.EmployeeID

----15----

SELECT p.ProductID, p.ProductName, p.unitPrice
FROM Products P JOIN Products P2
ON P.UnitPrice > P2.UnitPrice
WHERE P2.ProductName =  'Alice Mutton'


