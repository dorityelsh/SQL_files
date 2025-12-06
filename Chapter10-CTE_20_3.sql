---Chapter 10 -- CTE - -Common Table Expression

SELECT ProductID , ProductName , UnitPrice
, CAST(ROUND(UnitPrice*1.17 ,1) AS FLOAT) Total
FROM products
WHERE total > 50

SELECT *
FROM (SELECT ProductID , ProductName , UnitPrice
		, CAST(ROUND(UnitPrice*1.17 ,1) AS FLOAT) Total
		FROM products) P
WHERE total > 50

go
/*
WITH  cte_name [(col_name1, col2,…)]
AS
(
SELECT..
FROM…
)
SELECT *
FROM cte_name


*/


WITH cte_pro
AS
(SELECT ProductID , ProductName , UnitPrice
		, CAST(ROUND(UnitPrice*1.17 ,1) AS FLOAT) Total
		FROM products
)
SELECT *
FROM cte_pro
WHERE total > 50

GO
SELECT *
FROM cte_pro
GO

WITH P
AS
(SELECT ProductID , ProductName , UnitPrice
		, CAST(ROUND(UnitPrice*1.17 ,1) AS FLOAT) Total
		FROM products
)
SELECT *
FROM P
WHERE total > 50


GO

WITH P(ID ,ProductName,Price,AfterTax)
AS
(SELECT ProductID , ProductName , UnitPrice
		, CAST(ROUND(UnitPrice*1.17 ,1) AS FLOAT) --as total
		FROM products
)
SELECT *
FROM P
WHERE AfterTax > 50




GO

WITH P(ID ,ProductName,categoryid,Price,AfterTax)
AS
(SELECT ProductID , ProductName , categoryid,UnitPrice
		, CAST(ROUND(UnitPrice*1.17 ,1) AS FLOAT) --as total
		FROM products
)
SELECT p.*, c.CategoryName
FROM P JOIN Categories c
ON p.categoryid = c.CategoryID
WHERE p.AfterTax > 50



select o.*,ot.orderid , ot.CustomerID
FROM (SELECT YEAR(orderdate) AS YY ,Count(*) count_orders
		FROM orders 
		GROUP BY YEAR(orderdate))o 
JOIN orders ot
ON O.YY = YEAR(OT.orderdate)



GO

WITH cte_o
AS
(SELECT YEAR(orderdate) AS YY ,Count(*) count_orders
		FROM orders 
		GROUP BY YEAR(orderdate)
)
SELECT o.OrderID , o.CustomerID , o.OrderDate , cte_o.YY, cte_o.count_orders 
FROM cte_o join orders o
ON cte_o.yy = YEAR(o.OrderDate)



SELECT YEAR(orderdate) AS YY ,orderid , customerid
	, Count(*)OVER() COUNT_ALL
	,COUNT(*) OVER(PARTITION BY YEAR(orderdate)) count_by_year
FROM orders 

---Windowed functions can only appear in the SELECT or ORDER BY clauses.


SELECT ProductID , ProductName ,CategoryID,  UnitPrice
,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum
FROM products
WHERE DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC)=1


SELECT *
FROM (SELECT ProductID , ProductName ,CategoryID,  UnitPrice
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum
	FROM products) P
WHERE ranknum=1

GO

WITH p
as
(SELECT ProductID , ProductName ,CategoryID,  UnitPrice
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN
	FROM products)
SELECT *
FROM P
WHERE ranknum_MAX=1
OR ranknum_MIN=1
ORDER BY UnitPrice



GO

WITH p
as
(SELECT ProductID , ProductName ,CategoryID,  UnitPrice
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN
	FROM products
	WHERE categoryid <= 5)
SELECT *
FROM P


--The ORDER BY clause is invalid in views, inline functions, derived tables, subqueries, and common table expressions
GO

WITH p
as
(SELECT ProductID , ProductName ,CategoryID,  UnitPrice
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN
	FROM products
	WHERE categoryid <= 5
	ORDER BY unitprice )
SELECT *
FROM P


---Complex CTE


/*
WITH  cte_name1 [(col_name1, col2,…)]
AS
(
SELECT..
FROM…
),
cte_name2 [(col_name1, col2,…)]
AS
(
SELECT...
FROM...
)
SELECT *
FROM cte_name1 JOIN cte_name2
ON ...
UNION 
SELECT 
FROM cte_name2


*/

GO
WITH cte1 (NAME)
AS

(SELECT 'Moshe'),
cte2 (name)
AS
(SELECT 'Elad')
SELECT *
FROM cte1
UNION
SELECT *
FROM cte2


go

SELECT AVG(unitprice) avg_all 
FROM products


SELECT categoryid, AVG(unitprice)  avg_by_cat
FROM products
GROUP BY CategoryID


SELECT *
FROM products


GO

WITH
avg_all_tbl
AS
(SELECT AVG(unitprice) avg_all 
FROM products
),
avg_cat_tbl
AS
(SELECT categoryid, AVG(unitprice)  avg_by_cat
FROM products
GROUP BY CategoryID)
SELECT *
FROM avg_all_tbl




GO

WITH
avg_all_tbl
AS
(SELECT AVG(unitprice) avg_all 
FROM products
),
avg_cat_tbl
AS
(SELECT categoryid, AVG(unitprice)  avg_by_cat
FROM products
GROUP BY CategoryID)
SELECT *
FROM avg_cat_tbl
UNION
SELECT null,avg_all
FROM avg_all_tbl
order by categoryid DESC 



GO

WITH
avg_all_tbl
AS
(SELECT AVG(unitprice) avg_all 
FROM products
),
avg_cat_tbl
AS
(SELECT categoryid, AVG(unitprice)  avg_by_cat
FROM products
GROUP BY CategoryID)
SELECT CAST (categoryid AS VARCHAR) CatID, avg_by_cat
FROM avg_cat_tbl
UNION
SELECT 'AVG_GLOBAL',avg_all
FROM avg_all_tbl
order by categoryid  



GO

WITH
avg_all_tbl
AS
(SELECT AVG(unitprice) avg_all 
FROM products
),
avg_cat_tbl
AS
(SELECT categoryid, AVG(unitprice)  avg_by_cat
FROM products
GROUP BY CategoryID)
SELECT *,avg_by_cat-avg_all
FROM avg_cat_tbl CROSS JOIN avg_all_tbl



GO

WITH p
as
(SELECT ProductID , ProductName ,CategoryID,  UnitPrice
		,min(unitprice) OVER(PARTITION BY categoryid ) Min_price
		,max(unitprice) OVER(PARTITION BY categoryid ) MAX_price
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX
		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN
	FROM products)
SELECT ProductID , ProductName ,CategoryID,  UnitPrice
, Min_price,MAX_price
FROM P
WHERE ranknum_MAX=1
OR ranknum_MIN=1
go

WITH pas(SELECT ProductID , ProductName ,CategoryID,  UnitPrice		,min(unitprice) OVER(PARTITION BY categoryid ) Min_price		,max(unitprice) OVER(PARTITION BY categoryid ) MAX_price		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN,		min(unitprice) OVER(PARTITION BY categoryid ) - max(unitprice) OVER(PARTITION BY categoryid ) diff	FROM products)SELECT ProductID , ProductName ,CategoryID,  UnitPrice, Min_price,MAX_price,diffFROM PWHERE ranknum_MAX=1OR ranknum_MIN=1



go

WITH pas(SELECT ProductID , ProductName ,CategoryID,  UnitPrice		,min(unitprice) OVER(PARTITION BY categoryid ) Min_price		,max(unitprice) OVER(PARTITION BY categoryid ) MAX_price		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN			FROM products)SELECT ProductID , ProductName ,CategoryID,  UnitPrice, Min_price,MAX_price,MAX_price-Min_priceFROM PWHERE (ranknum_MAX=1OR ranknum_MIN=1)
AND MAX_price-Min_price>50



go

WITH p1as(SELECT ProductID , ProductName ,CategoryID,  UnitPrice		,min(unitprice) OVER(PARTITION BY categoryid ) Min_price		,max(unitprice) OVER(PARTITION BY categoryid ) MAX_price		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice DESC) ranknum_MAX		,DENSE_RANK() OVER(PARTITION BY categoryid ORDER BY unitprice ) ranknum_MIN			FROM products),P2AS(SELECT *, MAX_price-Min_price AS DIFFFROM P1WHERE ranknum_MAX=1OR ranknum_MIN=1)
SELECT *
FROM p2
where diff>50
