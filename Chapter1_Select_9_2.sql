---Chapter 1 --- SELECT 

SELECT *
FROM Categories


SELECT *
FROM employees


SELECT LastName
FROM employees


SELECT employeeid ,LastName , FirstName,HireDate
FROM employees


SELECT EMPLOYEEID                   ,LASTNAME , FIRSTNAME

			,HIREDATE
from 
employees



SELECT LastName , FirstName,employeeid ,HireDate
FROM employees


--Invalid column name 'id'.
SELECT id
FROM products

/*
--Invalid column name 'id'.
SELECT id
FROM products
*/

SELECT ProductID
FROM products



--Invalid object name 'product'.
SELECT ProductID
FROM product

USE master

SELECT ProductID
FROM products

USE Northwind


SELECT ProductID
FROM products

USE AdventureWorks2017

SELECT *
FROM person.Person

SELECT *
FROM dbo.ErrorLog

SELECT *
FROM ErrorLog


SELECT USER

SELECT *
FROM HumanResources.Department


SELECT *
FROM Northwind.dbo.Products



USE Northwind


-- + , - ,* , /

SELECT ProductID , ProductName, UnitPrice
	,(UnitPrice +10)*2
FROM dbo.Products

---Disallowed implicit conversion from data type datetime to data type int

SELECT EmployeeID , LastName , FirstName , HireDate
	,HireDate *2
FROM dbo.Employees



SELECT EmployeeID 
	, LastName 
	, FirstName 
	, HireDate
	,HireDate +2
	,HireDate -2
FROM dbo.Employees


--Concatenation

SELECT EmployeeID , LastName + FirstName , HireDate
	
FROM dbo.Employees



SELECT EmployeeID , LastName +' '+ FirstName , HireDate
	
FROM dbo.Employees




SELECT EmployeeID ,'The last name is: '+ LastName +' and the first name is: '+ FirstName , HireDate
FROM dbo.Employees



SELECT EmployeeID ,'The last name is: '+ LastName +' and the first name''s: '+ FirstName , HireDate
FROM dbo.Employees




-------------------------ALIAS---------------------------------------
---------------------------------------------------------------------

SELECT EmployeeID ID , LastName +' '+ FirstName , HireDate
FROM dbo.Employees


SELECT EmployeeID AS ID 
	, LastName +' '+ FirstName AS FullName
	, HireDate
FROM dbo.Employees




SELECT EmployeeID AS ID 
	, LastName +' '+ FirstName AS Full_Name
	, HireDate
FROM dbo.Employees




SELECT EmployeeID AS ID 
	, LastName +' '+ FirstName AS "Full Name"
	, HireDate
FROM dbo.Employees



SELECT EmployeeID AS ID 
	, LastName +' '+ FirstName AS "select"
	, HireDate
FROM dbo.Employees



---DISTINCT

SELECT EmployeeID , LastName , country	,city
FROM dbo.Employees


SELECT  country	--,City
FROM dbo.Employees




SELECT DISTINCT country	--,City
FROM dbo.Employees


SELECT DISTINCT country	,City
FROM dbo.Employees


SELECT DISTINCT country	,City, EmployeeID
FROM dbo.Employees