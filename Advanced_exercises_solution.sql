

---------------------where & order by-------------
--------------------------------------------------
---1
SELECT TOP 1 with ties *
FROM orders
WHERE YEAR(OrderDate)= 1997
ORDER BY OrderDate DESC
 
----2
 SELECT *
 FROM Products
 ORDER BY UnitPrice DESC 
 OFFSET 9 ROWS FETCH NEXT 6 ROWS ONLY


---------------------Scalar Functions------------------
-------------------------------------------------------

---1 
SELECT CAST(employeeid AS varchar)+' '+LastName+' '+FirstName AS "Full Name"
	,CONVERT(VARCHAR,birthdate,5) AS "birthdate"
	,DATEDIFF(YY,hiredate,GETDATE()) AS "Seniority"
	,LOWER(LEFT(LastName,4)+RIGHT(firstname,3)+'@gmail.com') AS Email
	,HomePhone
	,SUBSTRING(homephone,2,CHARINDEX(')',HomePhone)-2) AS "Area code"
	,SUBSTRING(homephone,CHARINDEX(')',HomePhone)+1,LEN(homephone)-CHARINDEX(')',HomePhone)) AS Phone
 FROM Employees

---2
  SELECT employeeid, LastName,ISNULL(CONVERT(VARCHAR,reportsto) ,'No Manager') AS Manager_ID
 FROM Employees




 ---------------------Condition Functions---------------
-------------------------------------------------------

---1

  SELECT employeeid, LastName
  ,CASE reportsto WHEN 2 THEN 'Fuller'
				  WHEN 5 THEN 'Buchanan'
				  ELSE 'Big boss'
	END AS Manager_Name

 FROM Employees

----2
SELECT orderid, ProductID, unitprice*quantity AS Total,
	CAST(CASE WHEN unitprice *quantity >5000 then unitprice * quantity *0.7
		 WHEN unitprice *quantity > 3000  THEN unitprice *quantity *0.8
		 WHEN unitprice *quantity > 1000  THEN unitprice *quantity *0.9
		 ELSE unitprice *quantity 
	END AS NUMERIC(8,2)) AS New_Price
FROM [Order Details]

---3
SELECT ProductID,ProductName,SupplierID,unitprice, UnitsInStock,
	CASE WHEN SupplierID = 12 AND UnitsInStock > 20 THEN unitprice*0.7
		 ELSE UnitPrice
	END AS New_supplier_price
FROM products 

---4
SELECT OrderID, OrderDate, CustomerID,
	CASE WHEN DATEDIFF(DD,OrderDate, RequiredDate)>28 THEN 'We are really sorry'
	END AS "Apology"
FROM Orders
---5
SELECT OrderID, LEFT(CustomerID,2)+cast(OrderID AS NVARCHAR) ,
	YEAR(OrderDate), DATEDIFF(yy,OrderDate,GETDATE()), 
	CASE WHEN DATEDIFF(yy,OrderDate,GETDATE())>18 THEN 'not active'
	ELSE 'active'
	END AS "order status"
FROM Orders
WHERE (CustomerID like '%[A-F]%' 
OR CustomerID LIKE '%[T-Z]%')
AND DATEPART(QQ,OrderDate) in (1,3)
ORDER BY YEAR(OrderDate), OrderID


 ---------------------Join Tables----------------------
-------------------------------------------------------
---1
SELECT o.OrderID, p.productid,p.productname,p.unitprice
FROM Orders o JOIN [Order Details] od
ON o.OrderID = od.OrderID
	RIGHT JOIN products p
ON p.ProductID = od.ProductID



---2

SELECT c.CustomerID, c.CompanyName,o.OrderID,o.OrderDate,e.EmployeeID, e.LastName+' '+e.FirstName AS Full_name
 ,p.productid,p.productname,od.unitprice,od.Quantity, od.Discount
 , od.unitprice*od.Quantity*(1- od.Discount) AS New_price
FROM Orders o JOIN [Order Details] od
ON o.OrderID = od.OrderID
	 JOIN products p
ON p.ProductID = od.ProductID
	JOIN Employees e
ON e.EmployeeID = o.EmployeeID
	RIGHT JOIN Customers C
ON c.CustomerID = o.CustomerID


---3

SELECT c.CustomerID, c.CompanyName,p.productname
FROM Orders o JOIN [Order Details] od
ON o.OrderID = od.OrderID
	 JOIN products p
ON p.ProductID = od.ProductID
	 JOIN Customers C
ON c.CustomerID = o.CustomerID

---4

SELECT E.EmployeeID , E.LastName , E.HireDate
FROM Employees e JOIN Employees e5
ON e.HireDate  < e5.hiredate
AND e5.EmployeeID = 5

---5
SELECT e.EmployeeID, e.LastName, e.HireDate , m.EmployeeID,m.LastName,m.HireDate
FROM employees e JOIN   employees m
ON e.ReportsTo = m.EmployeeID
WHERE e.HireDate < m.HireDate
 
 ---------------------Group Functions------------------
-------------------------------------------------------

--1.

SELECT c.categoryid, c.categoryname, count(*) as "count" , AVG(p.unitprice) as avg_price
FROM products p JOIN categories c
ON p.CategoryID = c.CategoryID
WHERE c.CategoryID <=5
GROUP BY c.categoryid, c.CategoryName
HAVING count(*)>10
ORDER BY 4

---2.

SELECT	c.CustomerID, c.CompanyName, c.Phone,
		COUNT (O.OrderID) AS "NUMBER OF ORDERS PER CUSTOMER"
FROM customers c LEFT join Orders o
ON C.CustomerID=O.CustomerID
GROUP BY c.CustomerID, c.CompanyName, c.Phone
--91 ROWS

--3.
SELECT	c.CustomerID, c.CompanyName, c.Phone,
		COUNT (O.OrderID) AS "NUMBER OF ORDERS PER CUSTOMER"
FROM customers c LEFT join Orders o
ON C.CustomerID=O.CustomerID
GROUP BY c.CustomerID, c.CompanyName, c.Phone
HAVING COUNT (O.OrderID)=0
--2 ROWS

--4.
SELECT	c.CustomerID, c.CompanyName, c.Phone,
		COUNT (O.OrderID) AS "NUMBER OF ORDERS PER CUSTOMER",
		ISNULL(SUM(OD.UnitPrice*OD.Quantity),0) AS "TOTAL PAYMENT"
FROM customers c LEFT join Orders o
ON C.CustomerID=O.CustomerID
LEFT JOIN [Order Details] OD
ON O.OrderID=OD.OrderID
GROUP BY c.CustomerID, c.CompanyName, c.Phone
ORDER BY 4
--91 ROWS

--5.
SELECT  E.EmployeeID AS "EMPLOYEE", 
		E.FirstName+ ' ' +E.LastName AS "FULL NAME",
		YEAR(O.OrderDate) AS "YEAR",
		COUNT(O.OrderID) AS "NUMBER OF ORDERS PER YEAR"
FROM Employees E JOIN Orders O
ON E.EmployeeID=O.EmployeeID
GROUP BY E.EmployeeID,E.FirstName+ ' ' +E.LastName,YEAR(O.OrderDate)
ORDER BY E.EmployeeID

--6.
SELECT TOP 3 E.EmployeeID AS "EMPLOYEE", 
		E.FirstName+ ' ' +E.LastName AS "FULL NAME",
		YEAR(O.OrderDate) AS "YEAR",
		COUNT(O.OrderID) AS "NUMBER OF ORDERS PER YEAR"
FROM Employees E JOIN Orders O
ON E.EmployeeID=O.EmployeeID
GROUP BY E.EmployeeID,E.FirstName+ ' ' +E.LastName,YEAR(O.OrderDate)
ORDER BY  4 DESC

--7.
SELECT	M.EmployeeID AS "MANAGERID", M.LastName AS "MANAGER LAST NAME" 
		,COUNT(E.EMPLOYEEID) "HOW MANY REPORTS TO HIM"
FROM Employees E  JOIN Employees M
ON E.ReportsTo=M.EmployeeID
GROUP BY M.EmployeeID,M.LastName 



--8.
SELECT  YEAR(O.OrderDate) AS "YEAR ON ORDER", 
		COUNT(O.OrderID) AS "NUMBER OF ORDERS",
		SUM(OD.UnitPrice) AS "SUM OF PRICES", 
		AVG(OD.UnitPrice) AS "AVG OF PRICES"
FROM Orders O JOIN [Order Details] OD
ON O.ORDERID=OD.ORDERID
GROUP BY YEAR(O.OrderDate)
--3 ROWS


  ---------------------Subquery------------------------
-------------------------------------------------------



---1
SELECT *
FROM employees
WHERE employeeid IN (SELECT ReportsTo
					 FROM employees)


SELECT *
FROM employees e 
WHERE EXISTS (SELECT 1
			  FROM employees m 
			  WHERE e.EmployeeID = m.ReportsTo)

---2

SELECT * 
FROM Customers 
WHERE customerid IN (SELECT customerid
					 FROM orders)



SELECT * 
FROM Customers c
WHERE EXISTS (SELECT 1
			  FROM orders o
			   WHERE c.customerid = o.customerid)

---3
SELECT * 
FROM Customers 
WHERE customerid NOT IN (SELECT customerid
					     FROM orders)

SELECT * 
FROM Customers c
WHERE NOT EXISTS (SELECT 1
			  FROM orders o
			   WHERE c.customerid = o.customerid)


---4
SELECT *
FROM suppliers 
WHERE supplierid IN (SELECT supplierid 
					FROM products
					WHERE categoryid IN (1,5))

SELECT *
FROM suppliers  s 
WHERE EXISTS (SELECT 1
					FROM products 
					WHERE s.SupplierID =SupplierID
					AND categoryid IN (1,5))


---5
SELECT *
FROM products
WHERE unitprice > (SELECT AVG(unitprice)
					FROM products)


SELECT *
FROM products p
WHERE EXISTS (SELECT 1
			 FROM products
			 HAVING p.unitprice > avg(unitprice))

---6

------ Correlated Subquery
SELECT ProductID, ProductName, UnitPrice, CategoryID
FROM Products O 
WHERE UnitPrice > (SELECT AVG(UnitPrice)
                   FROM Products I
                   WHERE O.CategoryID = I.CategoryID)


---Derived Table - SUBQUERY CAN BE USED IN THE FROM INSTEAD OF TABLE NAME 
SELECT ProductID, ProductName, UnitPrice, CA.CategoryID, AVG_PRICE
FROM Products P JOIN (SELECT CategoryID, AVG(UnitPrice) AVG_PRICE
							FROM dbo.Products
							GROUP BY CategoryID) CA
ON P.CategoryID = CA.CategoryID
AND P.UnitPrice > CA.AVG_PRICE


------ EXISTS
SELECT ProductID, ProductName, UnitPrice, CategoryID
FROM Products O 
WHERE  EXISTS(SELECT AVG(UnitPrice)
                   FROM Products I
                   WHERE O.CategoryID = I.CategoryID
				   HAVING O.UnitPrice>AVG(UnitPrice) )


---7

SELECT *
FROM employees e
WHERE hiredate < (SELECT hiredate
				FROM employees
				WHERE e.reportsto = employeeid)

SELECT *
FROM employees e
WHERE EXISTS (SELECT hiredate
				FROM employees
				WHERE e.reportsto = employeeid
				AND e.hiredate < hiredate)
---8


SELECT  SupplierID , CompanyName
FROM Suppliers 
WHERE SupplierID   IN (SELECT SupplierID
						FROM products
						WHERE categoryid IN (SELECT categoryid 
											FROM Categories 
											WHERE categoryname IN( 'seafood','BEVERAGES')))

---9

select *
from  products 
order by 1 offset (select  count(*) /2  from products)-1 rows fetch next 2 rows only



-------------------Extra exercise------------------------
-------------------------------------------------------
	
	-----1
		--with win function


		SELECT o.orderid, o.orderdate,o.customerid, YEAR(o.orderdate) AS "Year",
			 count(*) OVER(PARTITION BY YEAR(orderdate), o.customerid )
			  AS Runing_sum
		FROM orders o 
		ORDER BY o.customerid


		go

		WITH NUMOFORDERS 
		AS
		(SELECT CustomerID,YEAR(orderdate) Yearorder, COUNT(*) numorder
		 FROM Orders
		 GROUP BY CustomerID,YEAR(orderdate))
		 SELECT o.OrderID,O.OrderDate , o.CustomerID,Yearorder,numorder
		 FROM NUMOFORDERS n join orders o
		 ON N.CustomerID = O.CustomerID
		 AND N.Yearorder = year(o.orderdate)
 		ORDER BY customerid
 
		 ---WITH S.Q.
 
		 SELECT  o.OrderID,O.OrderDate , o.CustomerID,NUMOFORDERS.Yearorder,NUMOFORDERS.numorder
		 FROM (SELECT CustomerID,YEAR(orderdate) Yearorder, COUNT(*) numorder
				FROM Orders
				GROUP BY CustomerID,YEAR(orderdate)) AS NUMOFORDERS 
		 join orders o
		 ON NUMOFORDERS.CustomerID = O.CustomerID
		 AND NUMOFORDERS.Yearorder = year(o.orderdate)
		 ORDER BY customerid

	---view
		create view  NUMOFORDERS 
		AS
		SELECT CustomerID,YEAR(orderdate) Yearorder, COUNT(*) numorder
		 FROM Orders
		 GROUP BY CustomerID,YEAR(orderdate)



		 SELECT o.OrderID,O.OrderDate , o.CustomerID,Yearorder,numorder
		 FROM NUMOFORDERS n join orders o
		 ON N.CustomerID = O.CustomerID
		 AND N.Yearorder = year(o.orderdate)
		ORDER BY customerid


	----2
		---WIN FUNCTION

	SELECT p.SupplierID, s.CompanyName,p.ProductName,p.UnitPrice
		,count(*) OVER(PARTITION BY s.supplierid) as num_pro
		, AVG(unitprice) OVER(PARTITION BY s.supplierid) as avg_pro
	FROM products p  JOIN suppliers s
	ON p.SupplierID = s.SupplierID
	
	---SUBQUERY	

	SELECT sup.supplierid, s.CompanyName,p.ProductName,p.UnitPrice, sup.num_pro , sup.avg_pro
	FROM (SELECT supplierid , count(*) AS num_pro, AVG(unitprice) as avg_pro
		FROM products
		GROUP BY supplierid) sup JOIN suppliers s
		ON sup.supplierid = s.supplierid
		JOIN products p
		ON p.supplierid = s.supplierid

	---CTE
	
	WITH CTE_SUP AS
		(SELECT supplierid , count(*) AS num_pro, AVG(unitprice) as avg_pro
		FROM products
		GROUP BY supplierid)
		SELECT c.SupplierID, s.CompanyName,p.ProductName,p.UnitPrice, c.num_pro , c.avg_pro
		FROM CTE_SUP c  JOIN suppliers s
		ON c.SupplierID = s.SupplierID
		JOIN products p
		ON p.SupplierID = c.SupplierID

--view
CREATE VIEW CTE_SUP 
AS
SELECT supplierid , count(*) AS num_pro, AVG(unitprice) as avg_pro
FROM products
GROUP BY supplierid



SELECT c.SupplierID, s.CompanyName,p.ProductName,p.UnitPrice, c.num_pro , c.avg_pro
		FROM CTE_SUP c  JOIN suppliers s
		ON c.SupplierID = s.SupplierID
		JOIN products p
		ON p.SupplierID = c.SupplierID
------3

go
--Group func
SELECT   od.CustomerID,c.CompanyName
, MAX(od.Sum_order) AS Expensive_order
, MIN(od.Sum_order)AS Cheapest_order
	
FROM (SELECT o.orderid,o.CustomerID, SUM(unitprice*quantity) Sum_order
	FROM  [Order Details] od JOIN orders o
	ON od.orderid = o.orderid
	GROUP BY o.orderid,o.CustomerID )od 
JOIN customers c
ON c.CustomerID = od.CustomerID
group by od.CustomerID,c.CompanyName
go

---Win Func
SELECT  distinct od.CustomerID,c.CompanyName
, MAX(od.Sum_order)OVER(PARTITION BY od.customerid) AS Expensive_order
, MIN(od.Sum_order)OVER(PARTITION BY od.customerid) AS Cheapest_order
	
FROM (SELECT o.orderid,o.CustomerID, SUM(unitprice*quantity) Sum_order
	FROM  [Order Details] od JOIN orders o
	ON od.orderid = o.orderid
	GROUP BY o.orderid,o.CustomerID )od 
JOIN customers c
ON c.CustomerID = od.CustomerID


---cte
GO

WITH A
AS
(SELECT o.orderid, o.customerid,c.CompanyName, SUM(unitprice*quantity) Sum_order
FROM [Order Details] od JOIN orders o
ON od.orderid = o.orderid
join customers c
on c.CustomerID=o.CustomerID
GROUP BY o.orderid,o.customerid,c.CompanyName
)
SELECT  a.CustomerID,a.CompanyName
, MAX(a.Sum_order) AS Expensive_order
, MIN(a.Sum_order) AS Cheapest_order
from a
group by a.CustomerID,a.CompanyName
go
------4
WITH TOP_PRICE
AS
(
SELECT productid, productname , categoryid,unitprice
	,MAX(unitprice)OVER(PARTITION BY categoryid) max_price
	,rank()OVER(PARTITION BY categoryid ORDER BY unitprice DESC) rank_price
FROM products
)
SELECT productid, productname , categoryid,unitprice
FROM top_price
WHERE rank_price=1



-----5

SELECT productid, productname , categoryid,unitprice
	,SUM(unitprice)OVER(PARTITION BY categoryid) AS Sum_price
	,CAST(unitprice /SUM(unitprice)OVER(PARTITION BY categoryid) *100 AS VARCHAR)+'%' AS Ratio
FROM products

go
---6
WITH Best_month
AS
(SELECT YEAR(orderdate) yy , MONTH(orderdate) mm
,COUNT(*) Num_order---- OVER(PARTITION BY YEAR(orderdate),MONTH(orderdate))AS Num_order
FROM orders
group by YEAR(orderdate)  , MONTH(orderdate) 
 )
SELECT YY,mm,num_order--- over(partition by yy)
FROM best_month o

where num_order in(select max(num_order) 
					from best_month i
					where  o.yy=i.yy)
ORDER BY 1


SELECT *
FROM (
	SELECT  YEAR(orderdate) yy , MONTH(orderdate) mm
	,COUNT(*) AS Num_order
	,DENSE_RANK() over(PARTITION BY YEAR(orderdate) order by count(*) desc) as "rank"
	FROM orders
	group by YEAR(orderdate)  , MONTH(orderdate))RANK_TAABLE
WHERE rank=1


------7

SELECT e.employeeid, e.lastname,count(*)
,CAST(COUNT(*) AS MONEY)/(SELECT CAST(COUNT(*) AS MONEY) AS count_ord FROM orders WHERE YEAR(orderdate)=1997) *100 AS "%FromTotal"
FROM employees e JOIN orders o
ON e.EmployeeID  = o.EmployeeID
WHERE YEAR(o.orderdate)=1997
GROUP BY e.employeeid, e.lastname

---8
go
WITH best_worst_Order
AS
(SELECT o.orderid , o.customerid, c.companyname, sum(OD.unitprice*od.quantity) sum_order
FROM Orders O JOIN [Order Details] OD
ON o.orderid=od.orderid
JOIN customers c
ON o.customerid =c.customerid
GROUP BY o.orderid , o.customerid, c.companyname)

SELECT *
FROM best_worst_Order
WHERE sum_order = (select max(sum_order)
					FROM best_worst_Order)
OR sum_order = (select MIN(sum_order)
					FROM best_worst_Order)

GO
CREATE VIEW best_worst_Order
AS
SELECT o.orderid , o.customerid, c.companyname, sum(OD.unitprice*od.quantity) sum_order
FROM Orders O JOIN [Order Details] OD
ON o.orderid=od.orderid
JOIN customers c
ON o.customerid =c.customerid
GROUP BY o.orderid , o.customerid, c.companyname

SELECT *
FROM best_worst_Order
WHERE sum_order = (select max(sum_order)
					FROM best_worst_Order)
OR sum_order = (select MIN(sum_order)
					FROM best_worst_Order)

-------------------PIVOT-------------------------------
-------------------------------------------------------
---1

SELECT month, [1996],[1997],[1998]
from (select orderid, year(orderdate) "year" ,month(orderdate) "month" FROM orders ) as od
PIVOT (count(od.orderid) for year in ([1996],[1997],[1998] )) pvt

---2
SELECT customerid, [1],[2],[3],[4],[5],[6],[7],[8],[9]
from (select orderid, EmployeeID ,CustomerID FROM orders ) as od
PIVOT (count(od.orderid) for employeeid in ([1],[2],[3],[4],[5],[6],[7],[8],[9] )) pvt

---3

SELECT employeeid, [1996],[1997],[1998]
from (select orderid, EmployeeID ,year(orderdate) as yy FROM orders ) as od
PIVOT (count(od.orderid) for yy in ([1996],[1997],[1998] )) pvt

--4

SELECT SUPPLIERID,[1],[2],[3],[4],[5],[6],[7],[8]
FROM (SELECT CategoryID, supplierid, unitprice FROM products) as p
PIVOT(AVG(unitprice) FOR categoryid IN ([1],[2],[3],[4],[5],[6],[7],[8])) AS PVT

--5

SELECT [2] as fuller ,[5] as buchanan
FROM(SELECT e.employeeid , e.reportsto
		FROM employees e JOIN employees m  
		ON e.ReportsTo = m.EmployeeID
) as e
PIVOT (COUNT(EMPLOYEEID)FOR reportsto IN ([2],[5]))AS PVT

---6
SELECT 'Num_country' as Country ,[Germany],[UK],[France],[Canada],[Spain],[Sweden]
FROM (SELECT customerid, country
		FROM customers) AS C
PIVOT (count(customerid) FOR country in ([Germany],[UK],[France],[Canada],[Spain],[Sweden])  )AS PVT




----------------------BASIC T-SQL-------------------------------------
----------------------------------------------------------------------

---1
DECLARE 
	@Suppid INT
	
	SET @Suppid = 2

	SELECT productid, productname , unitprice
	FROM products 
	WHERE supplierid = @Suppid

GO
---2
DECLARE
	@orderid INT

	SET @orderid = 10248

	SELECT  P.productid, p.productname, od.unitprice , od.quantity
	FROM [Order Details] od JOIN Products p
	ON OD.ProductID = P.ProductID
	where od.orderid = @orderid

----3
DECLARE
	@empid INT
	,@lname NVARCHAR(20)
	,@fname NVARCHAR(10)
	,@full_name NVARCHAR(40)
	,@hdate DATETIME
	,@seni INT

	SET @empid = 1

	SELECT @lname = lastname , @fname = firstname , @hdate = hiredate
	FROM employees
	WHERE employeeid = @empid


	SET @full_name = @lname +' '+@fname

	SET @seni = DATEDIFF (YY, @hdate,GETDATE())


	PRINT @full_name +' '+ CAST (@hdate AS VARCHAR)+' '+CAST(@seni AS VARCHAR)




	---4

GO

	---IF


	DECLARE
		@empid INT
		,@lname NVARCHAR(20)
		,@fname NVARCHAR(10)
		,@full_name NVARCHAR(40)
		,@hdate DATETIME
		,@seni INT

	SET @empid = 2

	SELECT @lname = lastname , @fname = firstname , @hdate = hiredate
	FROM employees
	WHERE employeeid = @empid


	SET @full_name = @lname +' '+@fname

	SET @seni = DATEDIFF (YY, @hdate,GETDATE())


	IF @seni >22 
		PRINT @full_name +' '+ CAST (@hdate AS VARCHAR)+' '+CAST(@seni AS VARCHAR)+'  You are fired!!!'

	ELSE 
		PRINT @full_name +' '+ CAST (@hdate AS VARCHAR)+' '+CAST(@seni AS VARCHAR)+' Keep working'



GO
	---CASE


	DECLARE
		@empid INT
		,@lname NVARCHAR(20)
		,@fname NVARCHAR(10)
		,@full_name NVARCHAR(40)
		,@hdate DATETIME
		,@seni INT
		,@message VARCHAR(30)

	SET @empid = 2

	SELECT @lname = lastname , @fname = firstname , @hdate = hiredate
	FROM employees
	WHERE employeeid = @empid


	SET @full_name = @lname +' '+@fname

	SET @seni = DATEDIFF (YY, @hdate,GETDATE())


	SET @message = CASE  WHEN @seni >22  THEN '  You are fired!!!'
						ELSE ' Keep working'
					END
		
		
		PRINT @full_name +' '+ CAST (@hdate AS VARCHAR)+' '+CAST(@seni AS VARCHAR)+' '+@message

	


GO

------  6


DECLARE
		@empid INT
		,@lname NVARCHAR(20)
		,@fname NVARCHAR(10)
		,@full_name NVARCHAR(40)
		,@hdate DATETIME
		,@seni INT
		,@message VARCHAR(30)

	SET @empid = 1
WHILE @empid <=9
	BEGIN
		SELECT @lname = lastname , @fname = firstname , @hdate = hiredate
		FROM employees
		WHERE employeeid = @empid


		SET @full_name = @lname +' '+@fname

		SET @seni = DATEDIFF (YY, @hdate,GETDATE())


		IF @seni >22 
			PRINT @full_name +' '+ CAST (@hdate AS VARCHAR)+' '+CAST(@seni AS VARCHAR)+' You are fired!!!'

		ELSE 
			PRINT @full_name +' '+ CAST (@hdate AS VARCHAR)+' '+CAST(@seni AS VARCHAR)+' Keep working'

		SET @empid = @empid+1
	END

GO


	-----7


DECLARE @num int 
SET @num = 1

WHILE (@num <= 10)
	BEGIN
		IF @num % 2 = 0
			BEGIN
				PRINT cast(@num as varchar(20)) + ' zugi' 
			END
		ELSE
			BEGIN 
				PRINT cast(@num as varchar(20)) + ' not zugi' 
		END
            SET	@num = @num + 1 
	END

	GO


	---8


	DECLARE
		@proid INT
		,@proname NVARCHAR(40)
		,@price MONEY



		SET @proid = 1


		WHILE @proid <=10
			BEGIN
				SELECT @proname = productname , @price = unitprice
				FROM products
				WHERE productid = @proid

				PRINT @price

				IF @price <20
					BEGIN
						SET @price = @price *1.1
						PRINT @proname +' new price '+CAST(@price AS VARCHAR)
					END
				ELSE
					PRINT @proname +' Old price '+CAST(@price AS VARCHAR)

				SET @proid = @proid +1

			END

GO

----9
--- A
DECLARE
	@supid INT,
	@supname VARCHAR(50),
	@city VARCHAR(25)

	SET @supid = 1

	SELECT @supname = companyname, @CITY = CITY
	FROM Suppliers
	WHERE SupplierID = @supid

	PRINT @supname+' '+@city

GO

----B

DECLARE
	@supid INT,
	@supname VARCHAR(50),
	@city VARCHAR(25),
	@countofprod INT

	SET @supid = 1

	SELECT @supname = companyname, @CITY = CITY
	FROM Suppliers
	WHERE SupplierID = @supid

	SELECT @countofprod = COUNT(*)
	FROM products
	WHERE SupplierID = @supid

	IF @countofprod > 2
		BEGIN
			PRINT 'keep working  with this supplier: '+@supname+' '+@city
			PRINT 'The number of products: '+CAST(@countofprod AS VARCHAR)
		END
	ELSE  
		BEGIN
			PRINT 'Stop working  with this supplier: '+@supname+' '+@city
			PRINT 'The number of products: '+CAST(@countofprod AS VARCHAR)
		END

 --- C
GO
DECLARE
	@supid INT,
	@supname VARCHAR(50),
	@city VARCHAR(25),
	@countofprod INT,
	@counter INT

	SET @supid = 1
	SET @counter = (SELECT COUNT(*) FROM suppliers)

	WHILE @supid <=@counter
		BEGIN
			SELECT @supname = companyname, @CITY = CITY
			FROM Suppliers
			WHERE SupplierID = @supid

			SELECT @countofprod = COUNT(*)
			FROM products
			WHERE SupplierID = @supid

			IF @countofprod > 2
				BEGIN
					PRINT 'keep working  with this supplier: '+@supname+' '+@city + ' The number of products: '+CAST(@countofprod AS VARCHAR)
				END
			ELSE  
				BEGIN
					PRINT 'Stop working  with this supplier: '+@supname+' '+@city+ ' The number of products: '+CAST(@countofprod AS VARCHAR)
				END
			SET @supid = @supid+1
		END

------10  
---A
DROP TABLE COPY_EMP;

SELECT employeeid, lastname , hiredate, 10000 salary, 10 depid
INTO copy_emp
FROM employees

---B
UPDATE copy_emp
SET depid = 20, salary = 8000
WHERE employeeid IN (1,3,5)

SELECT * FROM copy_emp
---C
DECLARE
	@empid INT
	,@depid INT
	,@sal MONEY
	,@name VARCHAR(25)

	SET @empid = 1
	SELECT @depid = depid , @sal = salary, @name = LastName
	FROM copy_emp
	WHERE employeeid = @empid

	IF @depid = 10 
		BEGIN
			SET @sal = @sal*1.1
			UPDATE copy_emp
			SET salary = @sal
			WHERE employeeid = @empid
		END
	ELSE 
		BEGIN
			SET @sal = @sal*1.2
			UPDATE copy_emp
			SET salary = @sal
			WHERE employeeid = @empid
		END

		PRINT @name +' department id is:  '+CAST(@depid AS VARCHAR)+' the new slary is: '+CAST(@sal AS VARCHAR)

GO
---D
DECLARE
	@empid INT
	,@depid INT
	,@sal MONEY
	,@name VARCHAR(25)
	,@counter INT

	SET @empid = 1
	SET @counter = (SELECT COUNT(*) FROM copy_emp)

WHILE @empid <@counter
BEGIN
	SELECT @depid = depid , @sal = salary, @name = LastName
	FROM copy_emp
	WHERE employeeid = @empid

	IF @depid = 10 
		BEGIN
			SET @sal = @sal*1.1
			UPDATE copy_emp
			SET salary = @sal
			WHERE employeeid = @empid
		END
	ELSE 
		BEGIN
			SET @sal = @sal*1.2
			UPDATE copy_emp
			SET salary = @sal
			WHERE employeeid = @empid
		END


		PRINT @name +' department id is:  '+CAST(@depid AS VARCHAR)+' the new slary is: '+CAST(@sal AS VARCHAR)
	SET @empid = @empid+1
END


SELECT * FROM copy_emp

------------Stored procedures & Exceptions---------------
---------------------------------------------------------


----1
CREATE PROCEDURE ord_price
@p_ordid INT,
@p_custid NVARCHAR(30) OUTPUT,
@p_company_name NVARCHAR(40) OUTPUT,
@p_finalprice MONEY OUTPUT

AS
	
		SELECT @p_custid=o.CustomerID,@p_company_name=C.Companyname ,@p_finalprice=sum(od.UnitPrice*Quantity*(1-od.Discount))
		FROM orders o join [Order Details] od 
		on 	o.OrderID=od.OrderID
		join customers c
		on c.CustomerID = o.CustomerID
		WHERE o.OrderID=@p_ordid
		GROUP BY o.CustomerID,o.OrderID,C.CompanyName

	


	
DECLARE @v_custid nvarchar(30),@V_company_name NVARCHAR(40),@v_finalprice money
EXEC ord_price 10888,@p_custid=@v_custid OUTPUT
,@p_company_name =@V_company_name OUTPUT
,@p_finalprice=@v_finalprice OUTPUT
SELECT @v_custid custmoer,@V_company_name company_name,@v_finalprice Total_price


---2
----Creating new table copied from the employees table
DROP TABLE new_emp

SELECT EmployeeID,LastName,FirstName,HireDate, 0  sal, 10 depid
INTO new_emp 
FROM Employees


---3
----get the all data rows from the new copied table
GO
SP_HELP new_emp

--second option:
SELECT * FROM new_emp

drop table log

----Creating log table
CREATE TABLE log
(id INT IDENTITY,
 errordate DATETIME,
 error_user VARCHAR(20),
 errornumber INT,
 ERRORMESSAGE VARCHAR(100))
 
 
 ---5
----Create the procedure update the new_emp table using is existing, if/else and try/catch
GO
CREATE PROCEDURE Procedure_Exercise1
	@employeeID int,
	@salary money,
	@class int,
	@return_value INT OUTPUT,
	@message VARCHAR(100)OUTPUT
AS
BEGIN
	BEGIN TRY
		UPDATE new_emp
		SET sal=@salary, depid=@class
		WHERE EmployeeID=@employeeID

		IF @@rowcount = 0
			BEGIN
				RAISERROR('Employee does not exist in the database table', 16,1)
			END
		ELSE
			SET @return_value = 1
			SET @message = 'The employee has been updated successfully'
	END TRY
	BEGIN CATCH
		
		SET @return_value = 0
		SET @message = ERROR_MESSAGE()
		INSERT INTO log
		VALUES (GETDATE(),USER ,ERROR_NUMBER(),ERROR_MESSAGE())
			
			
	END CATCH	  				 				
END

GO

----6
--Execute procedure with while loop

DECLARE
	@empid INT = 1
	,@v_return_value INT
	,@v_message VARCHAR(100)

WHILE @empid <=15
	BEGIN
	
		EXEC Procedure_Exercise1 @empid,20000,20,@v_return_value OUTPUT,@v_message OUTPUT
		PRINT CAST (@empid AS VARCHAR)+' '+CAST(@v_return_value AS VARCHAR)+' rows update '
		PRINT @v_message
		
		SET @empid =@empid+1
	END
	
SELECT * FROM new_emp
SELECT * FROM log

----7
----Create the procedure update the new_emp table using  try/catch
GO
CREATE PROCEDURE emp_raise
	@depid INT,
	@output_update INT OUTPUT,
	@output_message VARCHAR(100) OUTPUT
AS

BEGIN TRY
	BEGIN TRAN
		UPDATE new_emp
		SET sal=sal*1.2
		WHERE depid =@depid
		SET @output_update = @@ROWCOUNT
	IF @output_update > 0
		COMMIT
	 ELSE 
		RAISERROR('Employee does not exist in the database table', 16,1)
END TRY
BEGIN CATCH
	ROLLBACK
	INSERT INTO log
	VALUES (GETDATE(),USER ,ERROR_NUMBER(),ERROR_MESSAGE())
	SET	@output_message=ERROR_MESSAGE()		
END CATCH	  				 				


---8
--Execute procedure 

DECLARE
	@v_depid INT = 100
	,@V_output_update INT 
	,@V_output_message VARCHAR(100) 

EXEC emp_raise @v_depid,@V_output_update OUTPUT,@V_output_message OUTPUT
		
PRINT CAST(@V_output_update  AS VARCHAR)+' number rows affected'
PRINT @V_output_message


-----9
GO
CREATE PROCEDURE insert_ord
@p_custid NCHAR(5),
@p_emoid INT,
@p_ordate DATETIME,
@p_rewdate DATETIME,
@p_shippedat DATETIME,
@p_shipvia INT,
@p_freight MONEY,
@p_shipname NVARCHAR(40),
@p_shipAd NVARCHAR(60),
@p_shipCit NVARCHAR(15),
@p_shipR NVARCHAR(15),
@p_shipPost NVARCHAR(10),
@p_shipCount NVARCHAR(15),
@p_compname NVARCHAR(30) OUTPUT,
@p_phone NVARCHAR(30) OUTPUT,
@message NVARCHAR(100) OUTPUT

AS
BEGIN TRY
	
		 
		INSERT INTO Orders
		VALUES(@p_custid,@p_emoid,@p_ordate,@p_rewdate,@p_shippedat,@p_shipvia,@p_freight,
			@p_shipname,@p_shipAd,@p_shipCit,@p_shipR,@p_shipPost,@p_shipCount)
		
		SET @message= 'THERE IS A CUSTOMER UNDER THIS ORDER'
			
		SELECT @p_compname=CompanyName,	@p_phone=Phone
		FROM Customers
		WHERE CustomerID=@p_custid
END TRY

BEGIN CATCH
	
	SET @message= cast(@@rowcount as varchar(5))+' '+'affected, there is no customer!'
	INSERT INTO log
	VALUES(GETDATE(),USER,ERROR_NUMBER(),ERROR_MESSAGE())
END CATCH

----

DECLARE 
	@v_compN VARCHAR(30)
	,@v_phone VARCHAR(30)
	,@v_message VARCHAR(100)

	EXEC insert_ord 'ANTON',6,'2016-07-04 00:00:00.000',null,null,3,85,'FLOTZ'
		,'HAMERI 3','GIVATAIM','CENTER','5734','ISRAEL',@v_compN output,@v_phone output,@v_message output


SELECT @v_compN AS 'company name',@v_phone AS 'phone',@v_message

select *
from Orders
where CustomerID='ANTON'




---10

CREATE PROCEDURE info_emp
	@empid INT
	,@emp_details NVARCHAR(100) OUTPUT
	
AS
	DECLARE
		
		 @lname NVARCHAR(20)
		,@fname NVARCHAR(10)
		,@hdate DATETIME 
		,@seniority INT 
		
		
BEGIN TRY
			SELECT @lname = lastname , @fname = firstname , @hdate = hiredate
			FROM employees
			WHERE employeeid = @empid


			

			SET @seniority = DATEDIFF (YY, @hdate,GETDATE())


			IF @@rowcount= 0
				RAISERROR('Employee does not exist ', 16,1)
			ELSE IF @seniority >22 
				SET @emp_details= @lname +' '+@fname +' '+ CAST (@hdate AS VARCHAR)+' '+
					CAST(@seniority AS VARCHAR)+' you are fired!!!'
			ELSE 
				SET @emp_details= @lname +' '+@fname +' '+ CAST (@hdate AS VARCHAR)+' '+
					CAST(@seniority AS VARCHAR)+' keep working'
END TRY
BEGIN CATCH
	SET @emp_details=ERROR_MESSAGE()
	INSERT INTO log
	VALUES(GETDATE(),USER,ERROR_NUMBER(),ERROR_MESSAGE())
END CATCH


---Execute procedure


DECLARE
	@f_name VARCHAR(100)

	EXEC info_emp  @empid = 2 ,@emp_details=@f_name OUTPUT

	PRINT @f_name


GO

	DECLARE
	@f_name VARCHAR(100)

	EXEC info_emp  7 ,@f_name OUTPUT

	PRINT @f_name





