---Chapter 2 --- WHERE 


SELECT products.ProductID, Products.ProductName
	,products.UnitPrice
FROM dbo.Products


SELECT p.ProductID, P.ProductName,p.UnitPrice AS price,p.UnitsInStock
FROM dbo.Products   p


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductID = 1


SELECT *
FROM dbo.Products   p
WHERE P.ProductID = 1



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice <=10


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName = 'CHAI'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName = 'chai'




SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName = ' chai'


SELECT EmployeeID , LastName , FirstName , HireDate
FROM dbo.Employees
WHERE HireDate <= '1992-12-31'


--The conversion of a varchar data type to a datetime data type resulted in an out-of-range value.
SELECT EmployeeID , LastName , FirstName , HireDate
FROM dbo.Employees
WHERE HireDate <= '31-12-1992'



SELECT EmployeeID , LastName , FirstName , HireDate
FROM dbo.Employees
WHERE HireDate <= '12-31-1992'


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
,p.UnitPrice*p.UnitsInStock AS Total
FROM dbo.Products   p
WHERE Total  <=10



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
,p.UnitPrice*p.UnitsInStock AS Total
FROM dbo.Products   p
WHERE p.UnitPrice*p.UnitsInStock  <=10


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
,p.UnitPrice*p.UnitsInStock AS Total
--,P.CategoryID
FROM dbo.Products   p
WHERE P.CategoryID =7


---BETWEEN


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice BETWEEN 10 AND 15


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice BETWEEN 20 AND 15



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice NOT BETWEEN 10 AND 15

---IN (= OR)

SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice IN (10, 15 ,18,0)


---Cannot convert a char value to money. The char value has incorrect syntax.


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice IN (10, 15 ,18,0,'A')


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.UnitPrice NOT IN (10, 15 ,18,0)


---LIKE   %  _


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName = 'c'




SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE 'c%'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName = 'c%'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '%a'


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '%a%'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '%a%'


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '%a%a%'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '%aa%'


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '_a%'


SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '__a%'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName LIKE '__a_'



SELECT p.ProductID, P.ProductName,p.UnitPrice ,p.UnitsInStock
FROM dbo.Products   p
WHERE P.ProductName NOT LIKE '%a%'


---IS NULL


SELECT EmployeeID , LastName , FirstName , HireDate, Region
FROM dbo.Employees



SELECT EmployeeID , LastName , FirstName , HireDate, Region
FROM dbo.Employees
WHERE region = null




SELECT EmployeeID , LastName , FirstName , HireDate, Region
FROM dbo.Employees
WHERE region IS  null



SELECT EmployeeID , LastName , FirstName , HireDate, Region
FROM dbo.Employees
WHERE region IS NOT  null


SELECT EmployeeID , LastName , FirstName , City, Region
,City + Region
FROM dbo.Employees


SELECT EmployeeID , LastName , FirstName , ReportsTo,ReportsTo+10
FROM dbo.Employees

