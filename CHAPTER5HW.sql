---  GROUP FUNCTIONS ----
use Northwind
----1----

SELECT min(lastName)
FROM employees 

----2----

SELECT MAX(FirstName)
FROM Employees

----3----

SELECT COUNT (*)
FROM Employees

----4----

SELECT COUNT(Region)
FROM Employees

----5----

SELECT AVG(UnitPrice)
FROM Products

----6----

SELECT MAX(UnitPrice) "MAX" , AVG(UnitPrice) AVARAGE 
FROM Products

----7----

SELECT 
	CONVERT (VARCHAR(12),MAX(BirthDate),113) AS "MAX DATE",
	CONVERT (VARCHAR(12),MIN(BirthDate),113) AS "MIN DATE"
FROM Employees

----8----

SELECT COUNT(CustomerID) "NUMBER OF CUSTOMERS" 
FROM Customers

----9----

SELECT  COUNT (DISTINCT CustomerID)
FROM Orders

----10----

SELECT CategoryID,  MAX(UnitPrice), MIN(UnitPrice), AVG(UnitPrice)
FROM Products
GROUP BY CategoryID

----11----

SELECT SupplierID, MAX(UnitPrice) "ORDERED PRICES" 
FROM Products 
GROUP BY SupplierID
ORDER BY SupplierID DESC

----12----

SELECT SupplierID, AVG(UnitsInStock) AVARAGE
FROM Products
GROUP BY SupplierID
ORDER BY AVARAGE DESC

----13----

SELECT City, Country,count(CustomerID)
FROM Customers
group by City, Country

----14----

SELECT AVG (UnitPrice), CategoryID
FROM Products
WHERE UnitPrice>40
GROUP BY CategoryID

----15----

SELECT COUNT (CustomerID), City
FROM Customers 
WHERE City IN ('London','BERLIN', 'PARIS', 'RIO DE JANEIRO')
GROUP BY City

----16----

SELECT MAX(UnitPrice) "MAXIMUN PRICE", MIN(UnitPrice) "MINIMUM PRICE", AVG(UnitPrice) "AVARAGE", COUNT(ProductID) CAMOT, CategoryID, SupplierID
FROM Products
GROUP BY CategoryID, SupplierID

----17----

SELECT MAX(UnitPrice), CategoryID
FROM Products
GROUP BY CategoryID
HAVING MAX(UnitPrice)>40

----18-----

SELECT AVG(UnitPrice), SupplierID 
FROM Products
GROUP BY SupplierID
HAVING AVG (UnitPrice)>40

----19----

SELECT SUM(P.UnitsOnOrder) "SUM UnitsOnOrder", SUM(P.UnitsInStock) "SUM UnitsInStock", C.CategoryName
FROM Products P JOIN Categories C 
ON P.CategoryID= C.CategoryID
WHERE C.CategoryName LIKE '%C%'
GROUP BY C.CategoryName
HAVING SUM(P.UnitsOnOrder)>100 
ORDER BY C.CategoryName

----20----

SELECT Region, City, COUNT(CustomerID) "HOW MANY CUSTOMERS"
FROM Customers
WHERE (CITY LIKE '%M%'
OR CITY LIKE '%L%')
AND Region IS NOT NULL 
GROUP BY Region, CITY 
HAVING COUNT(CustomerID)>=2

----21----

SELECT LastName, COUNT(OrderID) "ORDERS FOR EMPLOYEE" , MAX(OrderDate)
FROM Employees E JOIN Orders O
ON E.EmployeeID= O.EmployeeID
GROUP BY LastName
HAVING COUNT(OrderID)>100 