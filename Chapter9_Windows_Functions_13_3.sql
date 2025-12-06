---Chapter 9 --- Windows Functions 


SELECT AVG(unitprice) AS Avg_price
	, sum(unitprice) as sum_price , count(*) as countrows
FROM products


SELECT categoryid, AVG(unitprice) AS Avg_price
	, sum(unitprice) as sum_price , count(*) as countrows
FROM products
GROUP BY CategoryID


SELECT categoryid,productid,productname , unitprice ,   AVG(unitprice) AS Avg_price
	, sum(unitprice) as sum_price , count(*) as countrows
FROM products
GROUP BY CategoryID,productid,productname , unitprice 



---OVER()
SELECT AVG(unitprice) AS Avg_price
	, sum(unitprice) as sum_price , count(*) as countrows
FROM products

SELECT categoryid,productid,productname 
	, unitprice 
	,AVG(unitprice)OVER() AS Avg_price
	, sum(unitprice)OVER() as sum_price 
	, count(*)OVER() as countrows
	,MIN(unitprice)OVER()  MIN_price
FROM products


SELECT categoryid,productid,productname 
	, unitprice 
	,(select AVG(unitprice)from products)
	
FROM products


SELECT categoryid,productid,productname 
	, unitprice 
	,AVG(unitprice)OVER() AS Avg_price
	,UnitPrice-AVG(unitprice)OVER()
FROM products


SELECT categoryid,productid,productname 
	, unitprice 
	, sum(unitprice)OVER() as sum_price 
	,CONCAT(UnitPrice /sum(unitprice)OVER()*100,'%') as pct
FROM products



SELECT categoryid,productid,productname 
	, unitprice 
	,AVG(unitprice)OVER() AS Avg_price
	, sum(unitprice)OVER() as sum_price 
	, count(*)OVER() as countrows
FROM products
WHERE categoryid = 1


SELECT categoryid,productid,productname 
	, unitprice 
	,AVG(unitprice)OVER() AS Avg_price
	, sum(unitprice)OVER() as sum_price 
	, count(*)OVER() as countrows
FROM products
WHERE categoryid = 5


SELECT categoryid,productid,productname 
	, unitprice 
	,AVG(unitprice)OVER() AS Avg_price
	, sum(unitprice)OVER() as sum_price 
	, count(*)OVER() as countrows
FROM products
WHERE categoryid IN ( 1,5)


---PARTITION BY 

---OVER([PARTITION BY colum1, colum2,...])
SELECT categoryid,productid,productname 
	, unitprice 
	,AVG(unitprice)OVER(PARTITION BY categoryid) AS Avg_price
	, sum(unitprice)OVER(PARTITION BY categoryid) as sum_price 
	, count(*)OVER(PARTITION BY categoryid) as countrows
FROM products
WHERE categoryid IN ( 1,5)


SELECT categoryid,productid,productname 
	, unitprice 
	,sum(unitprice)OVER() AS GrandTotal
	, sum(unitprice)OVER(PARTITION BY categoryid) as sum_by_cat 
	
FROM products
WHERE categoryid IN ( 1,5)



SELECT productid,productname 
	,categoryid
	, unitprice 
	
	, sum(unitprice)OVER(PARTITION BY categoryid) as sum_by_cat 
	,sum(unitprice)OVER() AS GrandTotal
	,CONCAT(sum(unitprice)OVER(PARTITION BY categoryid)/sum(unitprice)OVER()*100,'%') AS "%Change"
FROM products




---OVER([PARTITION BY colum1, colum2,...] [ORDER BY col1[asc|desc], col2[asc|desc]])


SELECT productid,productname 
	,categoryid
	, unitprice 
	
	, sum(unitprice)OVER(PARTITION BY categoryid) as sum_by_cat 
	,sum(unitprice)OVER() AS GrandTotal
	,CONCAT(sum(unitprice)OVER(PARTITION BY categoryid)/sum(unitprice)OVER()*100,'%') AS "%Change"
FROM products
WHERE categoryid = 1



SELECT productid,productname 
	,categoryid
	, unitprice 
	,sum(unitprice)OVER(ORDER BY unitprice) AS GrandTotal
	
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	,sum(unitprice)OVER() AS GrandTotal
	,sum(unitprice)OVER(ORDER BY unitprice DESC) AS Cum_Sum
FROM products
WHERE categoryid = 1

SELECT productid,productname 
	,categoryid
	, unitprice 
	,sum(unitprice)OVER() AS GrandTotal
	,sum(unitprice)OVER(ORDER BY productid ) AS Cum_Sum
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	,sum(unitprice)OVER() AS GrandTotal
	,sum(unitprice)OVER(ORDER BY unitprice DESC) AS Cum_Sum
	,sum(unitprice)OVER(PARTITION BY categoryid ORDER BY unitprice DESC) AS Cum_Sum_by_cat
FROM products
order by Cum_Sum DESC
/*
OVER([PARTITION BY colum1, colum2,...] [ORDER BY col1[asc|desc], col2[asc|desc]
									ROWS BETWEEN unbouded|N preceding and current row])

*/
SELECT productid,productname 
	,categoryid
	, unitprice 
	--,sum(unitprice)OVER(ORDER BY unitprice DESC) AS cum_sum1
	--,sum(unitprice)OVER(ORDER BY unitprice DESC
	--					  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cum_sum2
	,sum(unitprice)OVER(ORDER BY unitprice DESC
						  ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS cum_sum3
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	--,sum(unitprice)OVER(ORDER BY unitprice DESC) AS cum_sum1
	--,sum(unitprice)OVER(ORDER BY unitprice DESC
	--					  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW|UNBOUNDED|N FOLLOWING) AS cum_sum2
	,sum(unitprice)OVER(ORDER BY unitprice 
						  ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS cum_sum3
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	--,sum(unitprice)OVER(ORDER BY unitprice DESC) AS cum_sum1
	--,sum(unitprice)OVER(ORDER BY unitprice DESC
	--					  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cum_sum2
	,sum(unitprice)OVER(ORDER BY unitprice DESC
						  ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS cum_sum3
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	--,sum(unitprice)OVER(ORDER BY unitprice DESC) AS cum_sum1
	--,sum(unitprice)OVER(ORDER BY unitprice DESC
	--					  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cum_sum2
	,sum(unitprice)OVER(ORDER BY unitprice DESC
						  ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS cum_sum3
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	--,sum(unitprice)OVER(ORDER BY unitprice DESC) AS cum_sum1
	--,sum(unitprice)OVER(ORDER BY unitprice DESC
	--					  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cum_sum2
	,sum(unitprice)OVER(ORDER BY unitprice 
						  ROWS BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING) AS cum_sum3
FROM products
WHERE categoryid = 1









SELECT  OrderID , orderdate , YEAR(orderdate) AS YY, MONTH(orderdate) AS MM
	,COUNT(*)OVER() AS CountAll
	,COUNT(*)OVER(PARTITION BY YEAR(orderdate)) count_yy
	,COUNT(*)OVER(PARTITION BY YEAR(orderdate), MONTH(orderdate)) count_yy_mm
FROM orders


----row_number()over([partition by ...]order by...)


SELECT  OrderID , orderdate , YEAR(orderdate) AS YY, MONTH(orderdate) AS MM
	,ROW_NUMBER()OVER(order by orderid)
FROM orders


SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER(ORDER BY productid)
FROM products
WHERE categoryid = 1


--The function 'ROW_NUMBER' must have an OVER clause with ORDER BY.

SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER()
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER(ORDER BY productname)
FROM products
WHERE categoryid = 1



SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER(ORDER BY unitprice DESC)
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER(ORDER BY unitprice DESC) AS ROW_NUM
FROM products


SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER(ORDER BY categoryid , unitprice DESC) AS ROW_NUM
FROM products



SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER(PARTITION BY categoryid ORDER BY  unitprice DESC) AS ROW_NUM
FROM products


SELECT productid,productname 
	,categoryid
	, unitprice 
	,ROW_NUMBER()OVER( ORDER BY  unitprice DESC) AS ROW_NUM
	,ROW_NUMBER()OVER(PARTITION BY categoryid ORDER BY  unitprice DESC) AS ROW_NUM
FROM products

--rank()over(order by ...)
SELECT productid,productname 
	,categoryid
	, unitprice 
	,RANK()OVER(ORDER BY unitprice DESC)
	,DENSE_RANK()OVER(ORDER BY unitprice DESC)

FROM products
WHERE categoryid = 1



SELECT productid,productname 
	,categoryid
	, unitprice 
	,RANK()OVER(ORDER BY unitprice DESC)
	,DENSE_RANK()OVER(ORDER BY unitprice DESC)

FROM products



SELECT productid,productname 
	,categoryid
	, unitprice 
	,RANK()OVER(PARTITION BY categoryid ORDER BY unitprice DESC) rank_num
	,DENSE_RANK()OVER(PARTITION BY categoryid ORDER BY unitprice DESC) drank

FROM products


----NTILE(N)over([partition by ...]order by...)

SELECT productid,productname 
	,categoryid
	, unitprice 
	,NTILE (3)OVER(ORDER BY productid)
	--,DENSE_RANK()OVER(ORDER BY unitprice DESC)

FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	,NTILE (3)OVER(ORDER BY unitprice DESC)
FROM products
WHERE categoryid = 1


SELECT productid,productname 
	,categoryid
	, unitprice 
	,NTILE (5)OVER(ORDER BY unitprice DESC)
FROM products
WHERE categoryid = 1


--LEAD|LAG


SELECT productid,productname 
	,categoryid
	, unitprice 
	,LAG (unitprice ,1)OVER(ORDER BY unitprice ) lag_price
	,LAG (ProductName ,1)OVER(ORDER BY unitprice ) lag_price
	,LEAD (unitprice ,1)OVER(ORDER BY unitprice ) lead_price
FROM products
WHERE categoryid = 1