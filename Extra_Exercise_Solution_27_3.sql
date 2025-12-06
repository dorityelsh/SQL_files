USE Northwind

---WINDOWS FUNCTIONS
SELECT orderid ,YEAR(orderdate) AS YY, OrderDate , CustomerID
	,COUNT(*)OVER(PARTITION BY YEAR(orderdate), customerid) NUM_ORDERS
FROM Orders
ORDER BY customerid;

/*
SELECT DISTINCT a.*, b.OrderID , b.OrderDate,b.CustomerID,year(b.orderdate)
FROM (SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
	FROM Orders
	GROUP BY YEAR(orderdate) ,CustomerID) A JOIN
	Orders B 
	ON a.CustomerID =b.CustomerID
	--AND a.YY =year(b.orderdate)

ORDER BY 2



SELECT DISTINCT a.NUM_ORDERS, b.OrderID , b.OrderDate,b.CustomerID,year(b.orderdate)
FROM (SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
	FROM Orders
	GROUP BY YEAR(orderdate) ,CustomerID) A JOIN
	Orders B 
	ON a.CustomerID =b.CustomerID
	--AND a.YY =year(b.orderdate)

ORDER BY 2
*/
---Derived Table (S.Q. IN FROM) + JOIN

SELECT  a.*, b.OrderID , b.OrderDate,b.CustomerID,year(b.orderdate)
FROM (SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
	FROM Orders
	GROUP BY YEAR(orderdate) ,CustomerID) A JOIN
	Orders B 
	ON a.CustomerID =b.CustomerID
	AND a.YY =year(b.orderdate)

ORDER BY 2;


---CTE
WITH cte_tbl 
AS
(SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
FROM Orders
GROUP BY YEAR(orderdate) ,CustomerID
)
SELECT o.CustomerID , c.yy, o.OrderID,o.OrderDate, c.NUM_ORDERS
FROM cte_tbl C JOIN orders o
ON c.CustomerID = o.CustomerID
AND c.yy = year(o.orderdate);

GO
---View
CREATE VIEW v_order_num
AS
SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
FROM Orders
GROUP BY YEAR(orderdate) ,CustomerID;

go
SELECT o.CustomerID , v.yy, o.OrderID,o.OrderDate, v.NUM_ORDERS 
FROM v_order_num v JOIN orders o
ON v.CustomerID = o.CustomerID
AND v.yy = year(o.orderdate);



SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
INTO t_order_num
FROM Orders
GROUP BY YEAR(orderdate) ,CustomerID;


go
create view emp_order 
AS
	Select o.OrderDate, O.OrderID, o.CustomerID
	,count(o.OrderID) over (partition by year(o.orderdate),o.CustomerID) cat_count 
	from Orders o

go

select* from emp_order 

go


SELECT YEAR(orderdate) AS YY,  CustomerID
			,COUNT(*) NUM_ORDERS
INTO #t_order_num
FROM Orders
GROUP BY YEAR(orderdate) ,CustomerID;


select * from #t_order_num

UPDATE #t_order_num
set NUM_ORDERS =100