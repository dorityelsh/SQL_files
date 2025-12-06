---Targil 15 Page 10

SELECT ProductID , ProductName , UnitPrice
FROM Products


SELECT unitprice
FROM products
WHERE ProductName = 'alice mutton'


SELECT pro.ProductID 
, pro.ProductName 
, pro.UnitPrice
,alice.ProductName 
,alice.UnitPrice
FROM Products pro JOIN Products alice
ON alice.ProductName = 'alice mutton'
WHERE pro.UnitPrice >= alice.UnitPrice



SELECT pro.ProductID 
, pro.ProductName 
, pro.UnitPrice
,alice.ProductName 
,alice.UnitPrice
FROM Products pro JOIN Products alice
ON alice.ProductName = 'alice mutton'



SELECT pro.ProductID 
, pro.ProductName 
, pro.UnitPrice
,alice.ProductName 
,alice.UnitPrice
FROM Products pro JOIN Products alice
ON alice.ProductName in ( 'alice mutton','tofu')

SELECT * FROM DEP
SELECT * FROM EMP


SELECT *
FROM EMP CROSS JOIN DEP



SELECT *
FROM EMP , DEP



SELECT *
FROM EMP  JOIN DEP
ON emp.depid = dep.depid
WHERE empname like 'm%'

SELECT *
FROM EMP  JOIN DEP
ON emp.depid = dep.depid
AND empname like 'm%'

SELECT *
FROM EMP  JOIN DEP
ON emp.empid=1 

---non ansi join 

--CROSS JOIN
SELECT *
FROM EMP , DEP

---INNSER JOIN
SELECT *
FROM EMP , DEP
WHERE emp.depid = dep.depid


SELECT *
FROM EMP , DEP
WHERE emp.depid = dep.depid
AND (emp.empname LIKE 'M%'
OR emp.empname LIKE 'A%')



SELECT *
FROM EMP  , DEP
WHERE emp.empid=1 



use AdventureWorks2019


SELECT * FROM 
Sales.SpecialOfferProduct
WHERE ProductID = 680

SELECT * FROM Sales.SalesOrderDetail


SELECT od.SalesOrderDetailID , od.OrderQty, s.ProductID 
,H.OrderDate , H.Status
FROM Sales.SalesOrderDetail od JOIN Sales.SpecialOfferProduct S
ON OD.SpecialOfferID = s.SpecialOfferID
AND od.ProductID =s.ProductID
	JOIN sales.SalesOrderHeader h
ON h.SalesOrderID = od.SalesOrderID
WHERE s.ProductID = 776




SELECT od.SalesOrderDetailID , od.OrderQty, s.ProductID 
,H.OrderDate , H.Status
FROM Sales.SalesOrderDetail od JOIN Sales.SpecialOfferProduct S
ON OD.SpecialOfferID = s.SpecialOfferID
AND od.ProductID =s.ProductID
	JOIN sales.SalesOrderHeader h
ON h.SalesOrderID = od.SalesOrderID
and s.ProductID = 776



SELECT od.SalesOrderDetailID , od.OrderQty, s.ProductID 
,H.OrderDate , H.Status
FROM Sales.SalesOrderDetail od JOIN Sales.SpecialOfferProduct S
ON OD.SpecialOfferID = s.SpecialOfferID
AND od.ProductID =s.ProductID
and s.ProductID = 776
	JOIN sales.SalesOrderHeader h
ON h.SalesOrderID = od.SalesOrderID



SELECT od.SalesOrderDetailID , od.OrderQty, s.ProductID 
,H.OrderDate , H.Status
FROM Sales.SalesOrderDetail od JOIN Sales.SpecialOfferProduct S
ON s.ProductID = 776
AND od.ProductID =s.ProductID
and OD.SpecialOfferID = s.SpecialOfferID
	JOIN sales.SalesOrderHeader h
ON h.SalesOrderID = od.SalesOrderID
