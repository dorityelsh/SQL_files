
---ORDER BY


/*
SELECT * |[DISTINCT] [table_alias].column|Expression [AS "ALIAS"][,COL2,.....]
FROM table_name [table_alias]
WHERE column|expression  operator value|'Text'|'yyyy-mm-dd'
AND |OR column|expression  operator value|'Text'|'yyyy-mm-dd'
...
ORDER BY column|Expression|Alias [ASC |DESC]{,column|Expression|Alias [ASC |DESC]}
*/


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY p.ProductName


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY p.ProductName ASC


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY p.ProductName DESC


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY p.UnitPrice



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY p.UnitPrice DESC


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
--, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY p.UnitPrice*1.17 DESC



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY AfterTax DESC



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY 5 DESC



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY CategoryID


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY CategoryID ,UnitPrice



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY CategoryID ,UnitPrice DESC



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY CategoryID DESC ,UnitPrice DESC




SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY 3 ,5 DESC


--TOP N
/*
SELECT [TOP N [PERCENT]][WITH TIES] * |[DISTINCT] [table_alias].column|Expression [AS "ALIAS"][,COL2,.....]
FROM table_name [table_alias]
WHERE column|expression  operator value|'Text'|'yyyy-mm-dd'
AND |OR column|expression  operator value|'Text'|'yyyy-mm-dd'
...
ORDER BY column|Expression|Alias [ASC |DESC]{,column|Expression|Alias [ASC |DESC]}
*/



SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p



SELECT TOP 10 p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p




SELECT TOP 5 p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p


SELECT TOP 10 p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY UnitPrice



SELECT TOP 10 p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY UnitPrice DESC


SELECT p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1


SELECT TOP 10 p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1



SELECT TOP 10 p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY unitprice DESC



SELECT TOP 10 PERCENT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY UnitPrice DESC



SELECT TOP 10 PERCENT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


---WITH TIES


SELECT   p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 3  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 4  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 4 WITH TIES  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 3 WITH TIES  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC

SELECT  TOP 6 WITH TIES  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 7 WITH TIES  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 8  WITH TIES  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC


SELECT  TOP 8 PERCENT  WITH TIES  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
WHERE categoryid = 1
ORDER BY UnitPrice DESC

---OFFSET & FETCH

SELECT   p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p



SELECT  TOP 10  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p



SELECT  TOP 10  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY productid DESC




SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY productid 
OFFSET 10 ROWS


SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY productid 
OFFSET 60 ROWS


SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY productid 
OFFSET 10 ROWS FETCH NEXT 10 ROWS ONLY


SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY productid 
OFFSET 10 ROWS FETCH NEXT 10 ROW ONLY



SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
FROM dbo.Products p
ORDER BY productid 
OFFSET 50 ROWS FETCH NEXT 10 ROW ONLY



SELECT e.EmployeeID , e.LastName , e.ReportsTo, Title
FROM employees e


SELECT o.OrderID , o.OrderDate , o.CustomerID
	,o.EmployeeID , o.Freight, o.Freight*1.17  AS Total
	,o.ShipCountry +' '+o.ShipCity AS "Location"
FROM orders o
WHERE o.OrderDate BETWEEN '1997-01-01' AND '1997-12-31'
AND o.Freight*1.17 BETWEEN 50 AND 100
ORDER BY EmployeeID , Total DESC