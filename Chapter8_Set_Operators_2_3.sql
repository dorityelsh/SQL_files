---CHAPTER 8  --- SET OPERATORS
--UNION , UNION ALL , INTERSECT , EXCEPT

CREATE TABLE A
(a_id INT)


CREATE TABLE B
(b_id INT)

SELECT * FROM A

INSERT INTO A
VALUES(1),
	  (2),
	  (3),
	  (4)


INSERT INTO B
VALUES(3),
	  (4),
	  (5),
	  (6)


SELECT * FROM A
SELECT * FROM B



SELECT * FROM A
UNION
SELECT * FROM B


SELECT * FROM A
UNION ALL
SELECT * FROM B

SELECT * FROM A
INTERSECT
SELECT * FROM B


SELECT * FROM A
EXCEPT
SELECT * FROM B


SELECT * FROM B
EXCEPT
SELECT * FROM A




SELECT * FROM A
EXCEPT
SELECT * FROM B
UNION
SELECT * FROM B
EXCEPT
SELECT * FROM A



SELECT * FROM A
EXCEPT
SELECT * FROM B
UNION
SELECT * FROM B
EXCEPT
SELECT * FROM A

GO

SELECT * FROM A
EXCEPT
SELECT * FROM B
UNION
(SELECT * FROM B
EXCEPT
SELECT * FROM A)



SELECT lastname , HomePhone
FROM employees


SELECT companyname , phone
FROM customers




SELECT lastname , HomePhone
FROM employees
UNION
SELECT companyname , phone
FROM customers


SELECT lastname , HomePhone
FROM employees
UNION ALL
SELECT companyname , phone
FROM customers


SELECT lastname , HomePhone
FROM employees
INTERSECT
SELECT companyname , phone
FROM customers

---All queries combined using a UNION, INTERSECT or EXCEPT operator must have an equal number of expressions in their target lists.

SELECT lastname , HomePhone,Country
FROM employees
UNION
SELECT companyname , phone
FROM customers




SELECT lastname , HomePhone,Country
FROM employees
UNION
SELECT companyname , phone, country
FROM customers



SELECT lastname , HomePhone,Country
FROM employees
UNION
SELECT country ,companyname , phone
FROM customers



SELECT lastname name , HomePhone phone ,Country
FROM employees
UNION
SELECT companyname , phone, Country
FROM customers


---Conversion failed when converting the nvarchar value 'ALFKI' to data type int.

SELECT employeeid, lastname , HomePhone,Country
FROM employees
UNION
SELECT customerid, companyname , phone, Country
FROM customers


SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country
FROM employees
UNION
SELECT customerid, companyname , phone, Country
FROM customers



SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate
FROM employees
UNION
SELECT customerid, companyname , phone, Country,getdate()
FROM customers


SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
FROM employees
UNION
SELECT customerid, companyname , phone, Country,NULL,null
FROM customers


SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
FROM employees
UNION
SELECT customerid, companyname , phone, Country,NULL,null
FROM customers
WHERE country = 'USA'


SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
FROM employees
WHERE country = 'USA'
UNION
SELECT customerid, companyname , phone, Country,NULL,null
FROM customers
WHERE country = 'USA'

SELECT *
FROM (SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
		FROM employees
	  UNION
	  SELECT customerid, companyname , phone, Country,NULL,null
	  FROM customers) U
WHERE country = 'USA'


SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
	,'EMP'  AS TableName
FROM employees
WHERE country = 'USA'
UNION
SELECT customerid, companyname , phone, Country,NULL,null,'CUST'
FROM customers
WHERE country = 'USA'


---Incorrect syntax near the keyword 'UNION'.

SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
	,'EMP'  AS TableName
FROM employees
WHERE country = 'USA'
ORDER BY 2
UNION
SELECT customerid, companyname , phone, Country,NULL,null,'CUST'
FROM customers
WHERE country = 'USA'
ORDER BY 2




SELECT CAST(employeeid AS VARCHAR) AS ID, lastname , HomePhone,Country,BirthDate,HireDate
	,'EMP'  AS TableName
FROM employees
WHERE country = 'USA'
UNION
SELECT customerid, companyname , phone, Country,NULL,null,'CUST'
FROM customers
WHERE country = 'USA'
ORDER BY 7


