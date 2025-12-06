---- chapter 6 --- SUBQURIES---

----1----

SELECT ProductName
FROM Products
WHERE UnitPrice < (SELECT UnitPrice
					FROM Products
					WHERE ProductID = 8)

----2----

SELECT ProductName, UnitPrice
FROM Products 
WHERE UnitPrice> (SELECT UnitPrice
				  FROM Products
				  WHERE ProductName = 'TOFU')

----3----

SELECT LastName, HireDate
FROM Employees
WHERE HireDate > (SELECT HireDate
				  FROM Employees
				  WHERE EmployeeID = 6)

----4----

SELECT ProductID, ProductName, UnitPrice
FROM Products 
WHERE UnitPrice> (SELECT AVG(UnitPrice)
				  FROM Products)

----5----
SELECT ProductName, UnitsInStock
FROM Products 
WHERE UnitsInStock < (SELECT MIN (UnitsInStock)
					  FROM Products
					  WHERE CategoryID = 5)

----6----

SELECT *
FROM Products
WHERE CategoryID IN (SELECT CategoryID
					FROM Products
					WHERE ProductName = 'CHAI')
AND ProductName <> 'CHAI' 

----7----

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice IN (SELECT UnitPrice
					FROM Products
					WHERE CategoryID = 5)

----8----

SELECT ProductName, UnitPrice 
FROM Products 
WHERE UnitPrice > ANY (SELECT UnitPrice
					FROM Products
					WHERE CategoryID = 5)

----9----

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice > ALL (SELECT UnitPrice
					FROM Products
					WHERE CategoryID = 5)

----10----

SELECT OrderID, OrderDate
FROM Orders
WHERE CustomerID IN (SELECT CustomerID
					FROM Customers
					WHERE Country IN ('FRANCE','GERMANY','SWEDEN'))
AND YEAR(OrderDate)=1997

----11----

SELECT ProductName, ProductID 
FROM Products
WHERE UnitPrice> (SELECT AVG(UnitPrice)
			      FROM Products
				  WHERE UnitsInStock>50)

----12----

SELECT ProductName
FROM Products
WHERE CategoryID IN (SELECT CategoryID
					FROM Categories
					WHERE CategoryName IN ('Beverages', 'Condiments'))
AND SupplierID IN (SELECT SupplierID
					FROM Suppliers
					WHERE  Region IS NULL )

----13----

SELECT CompanyName
FROM Suppliers
WHERE SupplierID IN (SELECT SupplierID
					FROM Products
					WHERE CategoryID IN (SELECT CategoryID
										FROM Categories
										WHERE CategoryName LIKE 'Beverages'))