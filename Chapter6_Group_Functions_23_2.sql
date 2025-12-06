---Chapter 6 -- Group Functions

--SUM , AVG , MIN , MAX , COUNT


SELECT ProductID , ProductName ,categoryid,  UnitPrice
FROM Products



SELECT  SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT"
FROM Products

--Operand data type nvarchar is invalid for sum operator.
SELECT  SUM( productname) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT"
FROM Products


SELECT  MIN(productname) AS "MIN",MAX(productname) AS "MAX"
	,COUNT(productname) AS "COUNT"
FROM Products


---count(column)
---COUNT(*)
---COUNT(DISTINCT column)


SELECT CustomerID , region
FROM Customers


SELECT  region
FROM Customers


SELECT  DISTINCT region
FROM Customers

SELECT COUNT(CustomerID) count_pk, COUNT(region) count_no_null , COUNT(*) count_all
,COUNT(DISTINCT region) count_distinct_value
FROM Customers





SELECT ProductID , ProductName ,categoryid,  UnitPrice
FROM Products


--- copy table products
SELECT ProductID , ProductName ,categoryid,  UnitPrice
INTO new_pro
FROM Products
WHERE categoryid = 1


SELECT *
FROM new_pro


UPDATE new_pro
SET unitprice = NULL
where unitprice <=15


SELECT *
FROM new_pro


SELECT  SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT"
	,count(*) count_all
FROM new_pro



SELECT *, ISNULL(unitprice,0)
FROM new_pro



SELECT  AVG(unitprice) AS "AVG", AVG(ISNULL(unitprice,0))
,SUM(UNITPRICE)/COUNT(*)
FROM new_pro



SELECT  SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid = 1


SELECT  SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid = 7



SELECT  SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)




SELECT  SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)
GROUP BY categoryid 


SELECT  categoryid catid,SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)
GROUP BY categoryid 


---Column 'Products.CategoryID' is invalid in the select list because it is not contained in either an aggregate function or the GROUP BY clause.


SELECT  categoryid catid,SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)



SELECT  categoryid ,SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT"
	, count(*)
FROM Products
--WHERE categoryid IN ( 1,7)
GROUP BY categoryid 


---Column 'Products.SupplierID' is invalid in the select list because it is not contained in either an aggregate function or the GROUP BY clause.

SELECT  categoryid ,supplierid, SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)
GROUP BY categoryid 



SELECT  categoryid ,supplierid, SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)
GROUP BY categoryid ,supplierid
ORDER BY categoryid ,supplierid


--An aggregate may not appear in the WHERE clause unless it is in a subquery contained in a HAVING clause or a select list, and the column being aggregated is an outer reference.

SELECT  categoryid ,supplierid, SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)
AND count(UnitPrice)>1
GROUP BY categoryid ,supplierid
ORDER BY categoryid ,supplierid



SELECT  categoryid ,supplierid, SUM( UnitPrice) AS "SUM" ,AVG(unitprice) AS "AVG"
	,MIN(unitprice) AS "MIN",MAX(unitprice) AS "MAX"
	,COUNT(unitprice) AS "COUNT", count(*)
FROM Products
WHERE categoryid IN ( 1,7)
GROUP BY categoryid ,supplierid
HAVING count(UnitPrice)>1
ORDER BY categoryid ,supplierid

SELECT *
FROM orders


SELECT COUNT(*)
FROM orders


SELECT YEAR(orderdate) AS YY ,COUNT(*) count_by_year
FROM orders
GROUP BY YEAR(orderdate)





SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM, COUNT(*) count_by_year
FROM orders
GROUP BY YEAR(orderdate),MONTH(orderdate)
ORDER BY yy ,mm



SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM, COUNT(*) count_by_year
FROM orders
WHERE YEAR(orderdate)=1997
GROUP BY YEAR(orderdate),MONTH(orderdate)
HAVING COUNT(*)>35
ORDER BY yy ,mm



SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM, COUNT(*) count_by_year
FROM orders
--WHERE YEAR(orderdate)=1997
GROUP BY YEAR(orderdate),MONTH(orderdate)
HAVING COUNT(*)>35
AND YEAR(orderdate)=1997
ORDER BY yy ,mm



---ROLLUP , CUBE, GROUPING SETS

---ROLLUP(A,B,C)
/*
A,B,C
A,B
A
()
*/


SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM, COUNT(*) count_by_year
FROM orders
GROUP BY ROLLUP(YEAR(orderdate),MONTH(orderdate))




---CUBE(A,B,C)
/*
A,B,C
A,B
A,C
B,C
A
B
C
()
*/


SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM, COUNT(*) count_by_year
FROM orders
GROUP BY CUBE(YEAR(orderdate),MONTH(orderdate))


--GROUPING SETS
SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM,employeeid, COUNT(*) count_by_year
FROM orders
GROUP BY YEAR(orderdate),MONTH(orderdate),employeeid


SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM,employeeid, COUNT(*) count_by_year
FROM orders
GROUP BY GROUPING SETS (YEAR(orderdate),MONTH(orderdate),employeeid)


SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM,employeeid, COUNT(*) count_by_year
FROM orders
GROUP BY GROUPING SETS ((YEAR(orderdate),MONTH(orderdate)),employeeid)


SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM,employeeid, COUNT(*) count_by_year
FROM orders
GROUP BY GROUPING SETS ((YEAR(orderdate),MONTH(orderdate)),(YEAR(orderdate),employeeid))


SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM,employeeid, COUNT(*) count_by_year
FROM orders
GROUP BY GROUPING SETS ((YEAR(orderdate),MONTH(orderdate)),(YEAR(orderdate),employeeid),())



SELECT YEAR(orderdate) AS YY ,MONTH(orderdate) AS MM,employeeid, COUNT(*) count_by_year
FROM orders
GROUP BY GROUPING SETS (YEAR(orderdate),(YEAR(orderdate),MONTH(orderdate)),(YEAR(orderdate),employeeid),())