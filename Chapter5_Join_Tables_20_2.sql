--Chapter 5 - Join tables

---INNER JOIN , OUTER JOIN , CROSS JOIN  , SELF JOIN 

SELECT * FROM Categories
SELECT * FROM products


SP_HELP products  -- (ALT+F1)


SELECT *
FROM Categories INNER JOIN products
ON categories.categoryid = products.CategoryID


SELECT productid, ProductName ,CategoryName , UnitPrice
FROM dbo.Categories c INNER JOIN dbo.products p
ON c.categoryid = p.CategoryID




SELECT productid, ProductName ,CategoryName , UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID


--Ambiguous column name 'categoryid'.

SELECT productid, ProductName,categoryid ,CategoryName , UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID


SELECT productid, ProductName,p.CategoryID ,CategoryName , UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID


SELECT p.productid, p.ProductName,p.CategoryID ,c.CategoryName , p.UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID




SELECT p.productid, p.ProductName,p.CategoryID ,c.CategoryName , p.UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID
WHERE p.CategoryID =1
ORDER BY UnitPrice


--Ambiguous column name 'categoryid'.

SELECT p.productid, p.ProductName
--,p.CategoryID 
,c.CategoryName , p.UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID
--WHERE p.CategoryID =1
ORDER BY categoryid , UnitPrice



SELECT p.productid, p.ProductName
--,p.CategoryID 
,c.CategoryName , p.UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID
--WHERE p.CategoryID =1
ORDER BY p.categoryid , UnitPrice




SELECT * FROM customers
SELECT * FROM orders


SELECT o.OrderID , c.CompanyName
	,o.OrderDate , c.Phone , c.City, c.Country, o.ShipCountry
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE c.CompanyName LIKE 'A%'


SELECT o.OrderID , c.CompanyName
	,o.OrderDate , c.Phone , c.City, c.Country, o.ShipCountry
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE LEFT(c.CompanyName,1) = 'A'




SELECT o.OrderID , c.CompanyName
	,o.OrderDate , c.Phone , c.City, c.Country, o.ShipCountry
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE SUBSTRING(c.CompanyName,1,1) = 'A'


SELECT o.OrderID , c.CompanyName
	,o.OrderDate , c.Phone , c.City, c.Country, o.ShipCountry
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE SUBSTRING(c.CompanyName,1,1) IN( 'A','F','S')

---JOINING MORE THAN 2 TABLES

/*
SELECT a.col , b.col ,....
FROM table1  a  [inner]JOIN table2 b
ON a.column = b.column |(condition/s)
	JOIN table3 c
ON C.column = a|b.column |(condition/s)

	JOIN table4 d
ON d.column = a|b|c.column |(condition/s)
....
WHERE condition/s
ORDER BY col1,..

*/


SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
	JOIN Employees e
ON e.EmployeeID = o.EmployeeID



SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
	JOIN Employees e
ON e.EmployeeID = o.EmployeeID
WHERE o.OrderID = 10250







SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone
	,replace (replace (c.phone, '.',''),'-',''),c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID
	JOIN Employees e
ON e.EmployeeID = o.EmployeeID
WHERE year(o.orderdate)=1996



---LEFT | RIGHT | FULL  [OUTER] JOIN

CREATE TABLE dep
(depid INT,
 depname VARCHAR(20)
 )

 CREATE TABLE emp
 (empid INT,
  empname VARCHAR(25),
  depid INT
 )


 SELECT * FROM DEP
 SELECT * FROM EMP


 INSERT INTO dep
 VALUES(10,'IT'),
		(20,'HR'),
		(30,'DA')
		

INSERT INTO emp
VALUES (1,'Moshe',10),
		(2,'Mor',10),
		(3,'Elad',null),
		(4,'Shira' , 30)


 SELECT * FROM DEP
 SELECT * FROM EMP

 ---INNER JOIN
 select *
 from emp JOIN dep
 ON emp.depid = dep.depid


  ---LEFT OUTER  JOIN
 select *
 from emp LEFT OUTER JOIN dep -- ALL ROWS FROM EMP
 ON emp.depid = dep.depid


  SELECT *
 FROM emp LEFT  JOIN dep -- ALL ROWS FROM EMP
 ON emp.depid = dep.depid



   SELECT *
 FROM emp RIGHT  JOIN dep -- ALL ROWS FROM DEP
 ON emp.depid = dep.depid



  SELECT *
 FROM emp FULL  JOIN dep -- ALL ROWS FROM DEP & EMP
 ON emp.depid = dep.depid



  SELECT *
 FROM emp  CROSS JOIN dep


  select *
 from emp JOIN dep
 ON emp.depid = dep.depid


   SELECT *
 FROM emp  CROSS JOIN dep

   SELECT *
 FROM emp JOIN dep
 ON emp.empid = 1


 SELECT p.productid, p.ProductName
,p.CategoryID ,p.SupplierID
,c.CategoryName , p.UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON c.categoryid = p.CategoryID



 SELECT p.productid, p.ProductName
,p.CategoryID ,p.SupplierID
,c.CategoryName , p.UnitPrice
FROM dbo.Categories c  JOIN dbo.products p
ON .categoryid = p.SupplierID



SELECT o.OrderID , o.CustomerID , c.CompanyName
FROM customers c JOIN orders o
ON c.CustomerID = o.CustomerID



SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM customers c LEFT  JOIN orders o
ON c.CustomerID = o.CustomerID
ORDER BY orderid




SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM customers c LEFT  JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE o.orderid IS NULL
ORDER BY orderid



SELECT C.*
FROM customers c LEFT  JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE o.orderid IS NULL
ORDER BY orderid




SELECT C.*,O.OrderID
FROM customers c   JOIN orders o
ON c.CustomerID = o.CustomerID



SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM  orders o LEFT  JOIN  customers c
ON c.CustomerID = o.CustomerID
ORDER BY orderid


SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM  orders o RIGHT  JOIN  customers c
ON c.CustomerID = o.CustomerID
ORDER BY orderid


SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM  orders o FULL  JOIN  customers c
ON c.CustomerID = o.CustomerID
ORDER BY orderid



---Return cross join
SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM  orders o   JOIN  customers c
ON C.CUSTOMERID ='ALFKI'


SELECT o.OrderID , o.CustomerID ,c.CustomerID, c.CompanyName
FROM  orders o   JOIN  customers c
ON O.CustomerID = o.CustomerID


---SELF JOIN


SELECT EmployeeID , LastName , ReportsTo, LastName
FROM employees




SELECT emp.EmployeeID AS empid  , emp.LastName AS  empname 
	, mng.EmployeeID  AS managerid , mng.LastName AS managername
FROM employees emp  join Employees mng
ON emp.ReportsTo = mng.EmployeeID


SELECT emp.EmployeeID AS empid  , emp.LastName AS  empname 
	, mng.EmployeeID  AS managerid , mng.LastName AS managername
FROM employees emp  LEFT join Employees mng
ON emp.ReportsTo = mng.EmployeeID



SELECT e.EmployeeID AS empid  , e.LastName AS  empname 
	, m.EmployeeID  AS managerid , m.LastName AS managername
FROM employees e  join Employees m
ON e.ReportsTo = m.EmployeeID

