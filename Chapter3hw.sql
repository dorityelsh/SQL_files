----CHAPTER 3---- SCALAR FUNCTIONS

----1----

SELECT LOWER(FirstName), UPPER(LastName)
FROM Employees
WHERE EmployeeID BETWEEN 3 AND 5 

----2----

SELECT FirstName, CHARINDEX('A', FirstName)
FROM Employees

SELECT FirstName 
FROM Employees
WHERE FirstName NOT LIKE '%A%' 

--SELECT firstName , CHARINDEX('a' , firstName) 
--FROM employees  
--WHERE CHARINDEX('a' , firstName) = 0

----3----

SELECT CategoryName, Description, CHARINDEX('I', Description,4)
FROM Categories

----4----

SELECT FirstName, LastName, SUBSTRING(FirstName,1,3)+SUBSTRING(LastName,1,1) USERNAME
FROM Employees

----5----

SELECT ProductID, ProductName, REPLACE(ProductName,'?','-')
FROM Products

----6----

SELECT GETDATE()

----7----

select CustomerID, OrderID, OrderDate, DATEADD(dd, 45, OrderDate)
from Orders

----8----

SELECT FirstName, DATEDIFF(YYYY,BIRTHDATE,GETDATE()) AS AGE 
FROM Employees

----9----

SELECT FirstName, DATENAME(DW,HireDate), DATEPART(YYYY,HireDatE) --YEAR(HIREDATE)
FROM Employees

----10----

SELECT ProductID, ROUND (UnitPrice*0.12,0) "NEW PRICE"
FROM Products

----11----

SELECT CAST(EmployeeID as nvarchar) +' '+ LastName as numlast, BirthDate
FROM Employees

----12----

SELECT UPPER(LASTNAME), CONVERT (char (12), BirthDate, 103)
FROM Employees
WHERE SUBSTRING(LastName, 1, 1) IN ('K', 'D') -- SUBSTRING(LastName, 1, 1) EXECUTING THE FIRST LETTER, REQUERED. 

----13----

SELECT CAST (ProductID as char) +' and ' + CAST (SupplierID as char) as product
FROM Products

SELECT  CAST(ProductID  AS  varchar(12))+'  AND  '+  CAST(SupplierID  AS  char(12))AS 'product', 
FLOOR(UnitPrice*1.165) "full price" 
FROM products 
WHERE FLOOR(UnitPrice*1.165) > 40 

----14----

SELECT LastName+' ' +CAST(LEN(LASTNAME)AS varchar) AS 'LAST', FirstName+' '+CAST(LEN(FirstName)AS varchar) AS 'FIRST' 
FROM Employees
 
 ----15----

 SELECT LastName, REVERSE(LASTNAME) AS 'REVERSE'
 FROM Employees 
 WHERE ReportsTo IS NOT NULL

 ----16----

 SELECT OrderID, OrderDate, RequiredDate
 FROM Orders
 WHERE DATEDIFF(Q, OrderDate,RequiredDate)=1

 ----17----

 SELECT SUBSTRING(CompanyName,1,4) COM
 FROM Customers
 WHERE CompanyName LIKE 'A%'

 ----18----

 SELECT LastName +' ' + CONVERT(char(25), BirthDate)  "BITH DATE", 
		CONVERT (VARCHAR, HIREDATE,104) AS "HIRE DATE", 
		ISNULL (CONVERT(VARCHAR, REPORTSTO),'NO MANAGER') AS MANAGER 
 FROM Employees
 WHERE LEN(LastName)>= LEN(FirstName)

