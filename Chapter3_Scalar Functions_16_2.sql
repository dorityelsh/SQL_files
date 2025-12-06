--Chapter 3 -  Scalar Functions

--Mathematical Functions

SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
,CEILING(p.UnitPrice*1.17) AS "CEILING"
FROM dbo.Products p


SELECT CEILING($123.45), CEILING($-123.45), CEILING($0.0);  


SELECT CEILING(123.45), CEILING(-123.45), CEILING(0.0);  


SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
,CEILING(p.UnitPrice*1.17) AS "CEILING"
,FLOOR(p.UnitPrice*1.17) AS "FLOOR"
,ROUND(p.UnitPrice*1.17,0) AS "ROUND-0"
,ROUND(p.UnitPrice*1.17,1) AS "ROUND-1"
,ROUND(p.UnitPrice*1.17,2) AS "ROUND-2"
FROM dbo.Products p

--STRING FUNCTIONS




SELECT  p.ProductID , p.ProductName 
	, UPPER(p.ProductName) as "upper case"
	,LOWER(p.ProductName) as "lower case"
FROM dbo.Products p


SELECT  p.ProductID , p.ProductName 
	, LEFT(p.ProductName,3) 
	,RIGHT(p.ProductName,3) 
	,SUBSTRING(p.ProductName,1,3)
	,SUBSTRING(p.ProductName,3,1)
FROM dbo.Products p



SELECT  p.ProductID , p.ProductName 
	, LEN(p.ProductName) 
	
FROM dbo.Products p


SELECT LEN('Hello World')



SELECT LEN('   Hello    World   ')


SELECT  p.ProductID , p.ProductName 
	, CHARINDEX(' ',p.ProductName) 
	
FROM dbo.Products p



SELECT  p.ProductID , p.ProductName 
FROM dbo.Products p
WHERE  CHARINDEX(' ',p.ProductName) = 0


SELECT  p.ProductID , p.ProductName 
FROM dbo.Products p
WHERE  CHARINDEX(' ',p.ProductName) > 0




SELECT CHARINDEX (' ','Hello World')


SELECT CHARINDEX ('L','Hello World')


SELECT CHARINDEX ('L','Hello World',3+1)

SELECT CHARINDEX ('L','Hello World',CHARINDEX ('L','Hello World')+1)

SELECT CHARINDEX ('L','Hello World',4+1)


SELECT CHARINDEX ('L','Hello World',
				CHARINDEX ('L','Hello World',
						CHARINDEX ('L','Hello World')+1)+1)

SELECT CHARINDEX ('L','Hello World',10+1)



SELECT  p.ProductID , p.ProductName 
	, REVERSE(p.ProductName) 
	
FROM dbo.Products p



SELECT  p.ProductID , p.ProductName 
	, REPLACE (p.ProductName,'?','-') 
	
FROM dbo.Products p



SELECT  p.ProductID , p.ProductName 
	, REPLACE (p.ProductName,'?',' ') 
	
FROM dbo.Products p



SELECT  p.ProductID , p.ProductName 
	, REPLACE (p.ProductName,'?','-ABCDEF-') 
	
FROM dbo.Products p


SELECT  p.ProductID , p.ProductName 
	, REPLACE (p.ProductName,'?','') 
	
FROM dbo.Products p


SELECT '#'+ ('   Hello    World   ')+'#'


SELECT '#'+ TRIM('   Hello    World   ')+'#'


SELECT '#'+ LTRIM('   Hello    World   ')+'#'

SELECT '#'+ RTRIM('   Hello    World   ')+'#'


SELECT '#'+ RTRIM(LTRIM('   Hello    World   '))+'#'

---Conversion failed when converting the nvarchar value 'Davolio' to data type int.

SELECT E.EmployeeID, E.LastName , e.FirstName 
	, E.EmployeeID+e.LastName +' '+ e.FirstName 

FROM dbo.employees E


SELECT E.EmployeeID, E.LastName , e.FirstName 
	, CONCAT(E.EmployeeID,' - ',e.LastName ,' ', e.FirstName )

FROM dbo.employees E







SELECT e.LastName , e.FirstName 
	, LOWER(left(lastname,3))+ left(firstname,1) AS UserName

FROM dbo.employees E


USE AdventureWorks2017

SELECT *
FROM employee


SELECT USER

SELECT *
FROM ErrorLog


SELECT HumanResources.Employee.BusinessEntityID,HumanResources.Employee.JobTitle
,HumanResources.Employee.Gender
FROM HumanResources.Employee


SELECT E.BusinessEntityID,e.JobTitle,e.Gender
FROM HumanResources.Employee E


SELECT h.BusinessEntityID , h.DepartmentID , h.StartDate
FROM HumanResources.EmployeeDepartmentHistory  H

USE Northwind

---ALIAS  --- " ", [ ]
---DATE ---'YYYY-MM-DD' | 'YYYYMMDD' | 'MM-DD-YYYY'
-- STRING    --- ' '




---DATE & TIME FUNCTIONS

SELECT GETDATE(), GETDATE()+20,GETDATE()-13

SELECT GETDATE(), GETDATE()+3,GETDATE()+3.0/24


SELECT employeeid, lastname, hiredate,GETDATE(), getdate()-HireDate
FROM employees


SELECT employeeid, lastname, hiredate,GETDATE()
, getdate()-HireDate
,YEAR(HireDate) AS YY
,MONTH(hiredate) AS MM
,DAY(hiredate) AS DD
FROM employees
WHERE YEAR(HireDate)=1993

SELECT employeeid, lastname, hiredate--,GETDATE()
,DATEDIFF( YY ,HireDate,getdate())  AS "Seniority"
,DATEDIFF( MM ,HireDate,getdate())  AS "Seniority"
,DATEDIFF( dd ,HireDate,getdate())  AS "Seniority"
FROM employees


SELECT employeeid, lastname, hiredate--,GETDATE()
,DATEDIFF( YY ,HireDate,getdate())  AS "Seniority"
,DATEDIFF( MM ,HireDate,getdate())  AS "Seniority"
,DATEDIFF( dd ,HireDate,getdate())  AS "Seniority"
FROM employees
WHERE DATEDIFF( YY ,HireDate,getdate())>29



SELECT employeeid, lastname, hiredate--,GETDATE()
,DATEADD( YY ,3,HireDate)  AS "ADD 3 YEARS"
,DATEADD( MM ,3,HireDate)  AS "ADD 3 MONTHS"
,DATEADD( HH ,3,HireDate)  AS "ADD 3 HH"
,DATEADD( DD ,-3,HireDate)  AS "ADD -3 DD"
FROM employees




SELECT employeeid, lastname, hiredate--,GETDATE()
,DATEPART( YY ,HireDate)  AS "YEARS"
,DATEPART( Q ,HireDate)  AS "QUARTER"
,DATEPART( HH ,HireDate)  AS "HH"
,DATEPART( DW ,HireDate)  AS "WEEKDAY"
FROM employees

SELECT employeeid, lastname, hiredate--,GETDATE()
,DATENAME( YY ,HireDate)  AS "YEARS"
,DATENAME( Q ,HireDate)  AS "QUARTER"
,DATENAME( MM ,HireDate)  AS "MM"
,DATENAME( DW ,HireDate)  AS "WEEKDAY"
FROM employees


SELECT EOMONTH(GETDATE())


SELECT CURRENT_TIMESTAMP, GETDATE()


---CONVERSION FUNCTIONS


SELECT 2+3


SELECT 2+'3'

---Conversion failed when converting the varchar value 'A' to data type int.

SELECT 2+'A'

SELECT CONCAT(2,'A')

SELECT CONCAT(2,2)

SELECT '2'+'3'


SELECT '2'+'A'


---CAST , CONVERT

--CAST (column|Expression AS NewDatatype)
--CONVERT(NewDatatype,column|Expression [,STYLE])


SELECT CAST('2' AS INT)   +CONVERT(INT,'3')



SELECT  p.ProductID , p.ProductName , p.CategoryID , p.UnitPrice
, p.UnitPrice*1.17 AS AfterTax
,CEILING(p.UnitPrice*1.17) AS "CEILING"
,FLOOR(p.UnitPrice*1.17) AS "FLOOR"
,CAST(ROUND(p.UnitPrice*1.17,0) AS INT) AS "ROUND-0"
,CONVERT(FLOAT,ROUND(p.UnitPrice*1.17,1)) AS "ROUND-1"
,CONVERT(MONEY,ROUND(p.UnitPrice*1.17,2)) AS "ROUND-2"
FROM dbo.Products p





SELECT E.EmployeeID, E.LastName , e.FirstName 
	, CAST(E.EmployeeID AS VARCHAR)+'-'+e.LastName +' '+ e.FirstName 

FROM dbo.employees E


SELECT E.EmployeeID, E.LastName , e.FirstName 
	, CONCAT(E.EmployeeID,' - ',e.LastName ,' ', e.FirstName )

FROM dbo.employees E


---- 'YYYY-MM-DD'   DATE
---- 'DD-MM-YY'     VARCHAR


SELECT E.EmployeeID, E.LastName , e.FirstName ,HireDate
--,CAST(HIREDATE as varchar)
--,CONVERT(VARCHAR(12),hiredate,5)
--,CONVERT(VARCHAR(12),hiredate,105)
--,CONVERT(VARCHAR(12),hiredate,3)
,CONVERT(VARCHAR(12),hiredate,103)
,CONVERT(VARCHAR(12),hiredate,113)
,CONVERT(VARCHAR,hiredate,113)
,CONVERT(VARCHAR(8),hiredate,113)
FROM dbo.employees E


--Format

SELECT E.EmployeeID, E.LastName , e.FirstName ,HireDate
,FORMAT(hiredate+10,'MM-yyyy')
,FORMAT(hiredate,'MMM-yyyy')
,FORMAT(hiredate,'MMMM-yyyy')
,FORMAT(hiredate,'yyyy-MMM-dd')
,FORMAT(hiredate,'dd-MM-yyyy')
FROM dbo.employees E


---ISNULL

SELECT E.EmployeeID, E.LastName , e.FirstName ,region , city
,city+region
,concat(city,region)
FROM dbo.employees E



SELECT E.EmployeeID, E.LastName , e.FirstName ,region , city
,ISNULL(region,'No region')
,ISNULL(region,'No region')+city
FROM dbo.employees E



SELECT E.EmployeeID, E.LastName , e.FirstName ,ReportsTo
,ReportsTo+10
,ISNULL(reportsto,0)
,ISNULL(reportsto,0)+10
,CAST(ISNULL(reportsto,0)+10 AS VARCHAR)
FROM dbo.employees E



SELECT od.OrderID , od.ProductID , od.UnitPrice , od.Quantity
,CAST(ROUND(od.UnitPrice *od.Quantity,1) AS FLOAT) AS Total
FROM [Order Details] od
WHERE CAST(ROUND(od.UnitPrice *od.Quantity,1) AS FLOAT) BETWEEN 1000 AND 2000
ORDER BY Total DESC


SELECT ISNUMERIC('A'),ISNUMERIC(2),ISNUMERIC('2,3')


SELECT employeeid, lastname, hiredate,GETDATE(), getdate()-HireDate
,ISNUMERIC(getdate()-HireDate)
,CAST(getdate()-HireDate AS FLOAT)
FROM employees


----CONDITION FUNCTIONS


---CASE | IIF

---SIMPLE CAE
/*

CASE column|exper  WHEN value THEN result
				  [WHEN value THEN result]
				  ....
					[ELSE result]
END [ AS "ALIAS"]

*/

SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN 1.1
	 END
FROM Products



SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN 1.1
					 ELSE 0
	 END
FROM Products

SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN 'OK'
					 ELSE 'NO'
	 END
FROM Products

--Error converting data type varchar to numeric.

SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN 1.1
					 ELSE 'NO'
	 END
FROM Products



SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN CAST(1.1 AS VARCHAR)
					 ELSE 'NO'
	 END
	 ,ISNUMERIC(CASE categoryid WHEN 1 THEN CAST(1.1 AS VARCHAR)
					 ELSE 'NO'
				 END)
FROM Products


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN 1.1*UnitPrice
					 ELSE UnitPrice
	 END
FROM Products


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE categoryid WHEN 1 THEN 1.1
					 WHEN 2 THEN 1.2
					 WHEN 3 THEN 1.3
					 WHEN 4 THEN 1.4
					 ELSE 1.5
	 END AS AfterRaise
FROM Products
ORDER BY 5 DESC



--SEARCH CASE


/*

CASE   WHEN column|exper operator value  THEN result
	   [WHEN column|exper operator value  THEN result]
				  ....
		[ELSE result]
END [ AS "ALIAS"]

*/


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE WHEN CategoryID =1 AND unitprice >100 THEN UnitPrice*0.9
		  WHEN CategoryID =2 AND unitprice >20 THEN unitprice*0.8
		  ELSE UnitPrice
	 END AS AfterDiscount
FROM Products
order by CategoryID


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CAST(CASE WHEN CategoryID =1 AND unitprice >100 THEN UnitPrice*0.9
				WHEN CategoryID =2 AND unitprice >20 THEN unitprice*0.8
				ELSE UnitPrice
		 END AS FLOAT) AS AfterDiscount
FROM Products
order by CategoryID



SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE unitprice WHEN 18 THEN 1
					WHEN 14 THEN 2
	 END
FROM Products


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE  WHEN unitprice <=18 THEN 1
		   WHEN unitprice<= 14 THEN 2
	 END
FROM Products


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE  WHEN unitprice <=14 THEN 1
		   WHEN unitprice<= 18 THEN 2
	 END
FROM Products


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,CASE  WHEN unitprice <=40 THEN 1
		   WHEN unitprice between 40 and 100  THEN 2
		   ELSE 3
	 END
FROM Products



---IIF

/*
IIF (logical_test , value_if_true, value_if_false) [AS "ALIAS"]
*/

SELECT ProductID , ProductName , CategoryID , UnitPrice
	,IIF( unitprice <=14 , 1 , 2) "CHECK"
	 
FROM Products


SELECT ProductID , ProductName , CategoryID , UnitPrice
	,IIF( unitprice <=14 , 1 , 
					IIF(unitprice <=18,2,3)) "CHECK"
	 
FROM Products



SELECT ProductID , ProductName , CategoryID , UnitPrice
	,IIF( p.CategoryID=1 AND unitprice >=100 , unitprice *0.9,null )
	 
FROM Products p
order by CategoryID



SELECT ProductID , ProductName , CategoryID , UnitPrice
	,IIF( p.CategoryID=1 or unitprice >=100 , unitprice *0.9,null )
	 
FROM Products p
order by CategoryID


---CHOOSE

SELECT CHOOSE(5,'A','B','C','D')


SELECT employeeid, lastname, hiredate
,DATENAME( DW ,HireDate)  AS "WEEKDAY"
,DATEPART(dw,hiredate)
,CHOOSE(DATEPART(dw,hiredate),'à','á','â','ã','ä','å','ù')
FROM employees