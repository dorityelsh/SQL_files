----Chapter 11 -- Pivot/Unpivot


SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
FROM orders


SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , COUNT(orderid)
FROM orders
GROUP BY YEAR(orderdate) , MONTH(orderdate)
ORDER BY YY,MM


SELECT *
FROM (SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY MM


SELECT mm as months , [1996],[1997],[1998]
FROM (SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY MM


SELECT mm as months , [1996],[1997]--,[1998]
FROM (SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY MM



SELECT mm as months , [1997],[1997],[1998]
FROM (SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY MM


SELECT mm as months , [1996] as Year96 ,[1997] AS Year97 ,[1998] AS Year98
FROM (SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY MM


SELECT categoryid , unitprice
FROM products

SELECT categoryid , SUM (unitprice)
FROM products
GROUP BY categoryid

SELECT *
FROM (SELECT categoryid , unitprice
	  FROM products ) P
PIVOT(SUM (unitprice) FOR categoryid IN ([1],[2],[3],[4],[5],[6],[7],[8])) pvt;



SELECT *
FROM (SELECT categoryid , unitprice,ProductName
	  FROM products ) P
PIVOT(SUM (unitprice) FOR categoryid IN ([1],[2],[3],[4],[5],[6],[7],[8])) pvt



SELECT *
FROM (SELECT categoryid , unitprice
	  FROM products ) P
PIVOT(SUM (unitprice) FOR categoryid IN ([1],[2],[3],[4])) pvt



SELECT [1] AS Cat1,[2] AS Cat2,[3] AS Cat3,[4] AS Cat4
FROM (SELECT categoryid , unitprice
	  FROM products ) P
PIVOT(SUM (unitprice) FOR categoryid IN ([1],[2],[3],[4])) pvt


SELECT 'TotalPrice' AS "sum by cat" ,[1] AS Cat1,[2] AS Cat2,[3] AS Cat3,[4] AS Cat4
FROM (SELECT categoryid , unitprice
	  FROM products ) P
PIVOT(SUM (unitprice) FOR categoryid IN ([1],[2],[3],[4])) pvt


SELECT 'TotalPrice' AS "sum by cat" 


SELECT *FROM (SELECT e.EmployeeID, o.OrderID	  FROM Orders o  JOIN Employees e	  ON o.EmployeeID = e.EmployeeID) emp_orderPIVOT (count(OrderID) FOR EmployeeID IN ([1],[2],[3],[4])) pvt


SELECT * FROM (SELECT LastName, OrderID		FROM orders o join Employees as e		ON e.EmployeeID=o.EmployeeID) p PIVOT (COUNT(orderid) FOR LastName in ([Davolio],[Fuller],[Leverling],[Peacock])) pvt



SELECT [1] AS 'Davolio' ,[2] AS 'Fuller'  ,[3] AS 'Leverling' ,[4] AS 'Peacock'FROM (SELECT  EmployeeID, OrderID 	FROM Orders ) OPIVOT (COUNT (OrderID) FOR EmployeeID IN ([1],[2],[3],[4])) PVT


select employeeid, lastname
from employees


SELECT *
FROM (SELECT YEAR(orderdate) AS YY ,DATEPART(Q,orderdate) AS QTR, MONTH(orderdate) AS MM , orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY QTR, MM


SELECT QTR,[1996],[1997],[1998]
FROM (SELECT YEAR(orderdate) AS YY ,DATEPART(Q,orderdate) AS QTR--, MONTH(orderdate) AS MM 
, orderid
		FROM orders) O
PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt
ORDER BY QTR


---UNPIVOT

WITH cte 
AS
(
SELECT [1] AS Cat1,[2] AS Cat2,[3] AS Cat3,[4] AS Cat4
FROM (SELECT categoryid , unitprice
	  FROM products ) P
PIVOT(SUM (unitprice) FOR categoryid IN ([1],[2],[3],[4])) pvt)
SELECT *
into unpivottbl
FROM cte




SELECT *
FRoM unpivottbl


SELECT *
FROM (
SELECT *
FRoM unpivottbl) U
UNPIVOT (price for cat in ([cat1],[cat2],[cat3],[cat4]) )upvt




SELECT cat as categoryid, price
FROM (
SELECT *
FRoM unpivottbl) U
UNPIVOT (price for cat in ([cat1],[cat2],[cat3],[cat4]) )upvt

---create new table from s.q.
SELECT *
INTO orderstbl
FROM (	SELECT mm as months , [1996],[1997],[1998]
		FROM (SELECT YEAR(orderdate) AS YY , MONTH(orderdate) AS MM , orderid
				FROM orders) O
		PIVOT (COUNT(orderid) FOR yy IN ([1996],[1997],[1998])) pvt ) T




SELECT *
FROM orderstbl


SELECT yy,months,NumOrders
FROM (SELECT * FROM orderstbl) T
UNPIVOT (NumOrders FOR YY IN ([1996],[1997],[1998])) Unpvt



SELECT * 
FROM (SELECT LastName, OrderID
		FROM orders o join Employees as e
		ON e.EmployeeID=o.EmployeeID) p 
PIVOT (COUNT(orderid) FOR LastName in ([Davolio],[Fuller],[Leverling],[Peacock])) pvt

drop table ordertbl1

SELECT * --into ordertbl1FROM (SELECT LastName, OrderID		FROM orders o join Employees as e		ON e.EmployeeID=o.EmployeeID) p 	PIVOT (COUNT(orderid) FOR LastName in ([Davolio],[Fuller],[Leverling],[Peacock])) pvtSELECT * FROM ordertbl1;SELECT empname, numordersFROM (SELECT * FROM ordertbl1) tunpivot (numorders for empname in ([Davolio],[Fuller],[Leverling],[Peacock])) unpvt



