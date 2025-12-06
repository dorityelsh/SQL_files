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


---DATE & TIME FUNCTIONS

SELECT GETDATE(), GETDATE()+20,GETDATE()-13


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
,DATEDIFF( MM ,HireDate,getdate())/12  AS "Seniority"
,DATEDIFF( dd ,HireDate,getdate())  AS "Seniority"
FROM employees