---Chapter 14 --- Views

use Northwind

SELECT *
FROM Invoices


select * from [Category Sales for 1997]



SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID

GO

CREATE VIEW cust_orders
AS
SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID




SELECT * FROM cust_orders


SELECT * FROM cust_orders


SELECT COUNTRY, COUNT(*) 
FROM cust_orders
GROUP BY COUNTRY


SELECT CompanyName, COUNT(*) 
FROM cust_orders
GROUP BY CompanyName
ORDER BY 2


SELECT * FROM cust_orders
WHERE country ='usa'

go

ALTER VIEW [dbo].[cust_orders]
AS
SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
	,UnitPrice*OD.Quantity*(1-OD.Discount) as TotalAfterDiscount
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	 LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID
	 left JOIN [Order Details] od
ON od.OrderID = o.OrderID




SELECT * FROM cust_orders


SELECT CompanyName , TotalAfterDiscount
FROM cust_orders


SELECT CompanyName , SUM(TotalAfterDiscount)
FROM cust_orders
GROUP BY CompanyName


go

ALTER VIEW [dbo].[cust_orders]
AS
SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
	,UnitPrice*OD.Quantity*(1-OD.Discount) as TotalAfterDiscount
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	 LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID
	 left JOIN [Order Details] od
ON od.OrderID = o.OrderID
WHERE c.Country='Germany'
AND e.EmployeeID = 1




SELECT * FROM cust_orders


SELECT CompanyName , TotalAfterDiscount
FROM cust_orders


SELECT CompanyName , SUM(TotalAfterDiscount)
FROM cust_orders
GROUP BY CompanyName


go
CREATE VIEW pro_details
AS
SELECT ProductID , ProductName , UnitPrice , CAST(ROUND(UnitPrice *1.17,2) AS MONEY) AS Total
FROM Products


GO

SELECT * FROM pro_details


go
ALTER VIEW pro_details
AS
SELECT ProductID , ProductName ,categoryid,
	UnitPrice , CAST(ROUND(UnitPrice *1.17,2) AS MONEY) AS Total
FROM Products



GO

SELECT P.* , C.CategoryName
FROM pro_details p JOIN Categories c
ON P.CategoryID= C.CategoryID



DROP TABLE new_pro


SELECT *
INTO cat_tbl
FROM Products
WHERE categoryid = 1


select * from cat_tbl



GO
CREATE VIEW v_cat_pro
AS
select ProductID, ProductName , UnitPrice , UnitsInStock 
, UnitPrice*UnitsInStock as priceqt
from cat_tbl


select * from v_cat_pro



GO

--The ORDER BY clause is invalid in views, inline functions, derived tables, subqueries, and common table expressions, unless TOP, OFFSET or FOR XML is also specified.

ALTER VIEW v_cat_pro
AS
select ProductID, ProductName , UnitPrice , UnitsInStock 
, UnitPrice*UnitsInStock as priceqt
from cat_tbl
ORDER BY priceqt desc




select * 
from v_cat_pro
ORDER BY priceqt desc

go

ALTER VIEW v_cat_pro
AS
select top 5 ProductID, ProductName , UnitPrice , UnitsInStock 
, UnitPrice*UnitsInStock as priceqt
from cat_tbl
ORDER BY priceqt desc


select * 
from v_cat_pro


select * from cat_tbl


UPDATE cat_tbl
SET unitprice = 38
where ProductID =1

UPDATE cat_tbl
SET unitprice = 100
where ProductID =2

select * 
from v_cat_pro

---Simple view

UPDATE v_cat_pro
SET unitprice = 10
where ProductID =2


select * 
from v_cat_pro


select * from cat_tbl



select * 
from v_cat_pro

DELETE FROM v_cat_pro
WHERE ProductID=1


select * from cat_tbl

--Complex view

UPDATE v_cat_pro
SET priceqt = 10
where ProductID =38


select * from cust_orders



DELETE FROM cust_orders
WHERE orderid = 10285


DELETE FROM cust_orders
WHERE COMPANYNAME = 'QUICK-Stop'

BEGIN TRAN

UPDATE cust_orders
SET COMPANYNAME = 'QS'
WHERE COMPANYNAME = 'QUICK-Stop'


SELECT * FROM Customers

rollback
---WITH CHECK OPTION


select * from cat_tbl

select * 
from v_cat_pro


UPDATE v_cat_pro
SET UnitPrice =0
WHERE productid = 38


select * from cat_tbl

select * 
from v_cat_pro


go

ALTER VIEW v_cat_pro
AS
select  ProductID, ProductName , UnitPrice , UnitsInStock 
, UnitPrice*UnitsInStock as priceqt
from cat_tbl
WHERE UnitPrice<=10




UPDATE v_cat_pro
SET UnitPrice =50
WHERE productid = 2


select * 
from v_cat_pro

go
ALTER VIEW v_cat_pro
AS
select  ProductID, ProductName , UnitPrice , UnitsInStock 
, UnitPrice*UnitsInStock as priceqt
from cat_tbl
WHERE UnitPrice<=10
WITH CHECK OPTION


---The attempted insert or update failed because the target view either specifies WITH CHECK OPTION or spans a view that specifies WITH CHECK OPTION and one or more rows resulting from the operation did not qualify under the CHECK OPTION constraint.

UPDATE v_cat_pro
SET UnitPrice =50
WHERE productid = 24

--(1 row affected)

UPDATE v_cat_pro
SET UnitPrice =5
WHERE productid = 24


select * 
from v_cat_pro



UPDATE v_cat_pro
SET ProductName = 'Bamba'
WHERE productid = 24