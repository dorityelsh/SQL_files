---Chapter 7 --- Subqueries

SELECT AVG(unitprice)
FROM products



SELECT productid , productname , unitprice--,AVG(unitprice)
FROM products



SELECT productid , productname , unitprice--,AVG(unitprice)
FROM products
WHERE UnitPrice >28


--An aggregate may not appear in the WHERE clause unless it is in a subquery contained in a HAVING clause or a select list, and the column being aggregated is an outer reference.

SELECT productid , productname , unitprice--,AVG(unitprice)
FROM products
WHERE UnitPrice >AVG(unitprice)

----Single row s.q.
---Subquery returned only 1 value
--- = , > , < , >= , <= ,<>

SELECT productid , productname , unitprice
FROM products
WHERE UnitPrice >(SELECT AVG(unitprice)
					FROM products)


SELECT hiredate
FROM employees
WHERE EmployeeID =2


SELECT employeeid, lastname, hiredate
FROM employees
WHERE hiredate <'1992-08-14'




SELECT employeeid, lastname, hiredate
FROM employees
WHERE hiredate <(SELECT hiredate
				FROM employees
				WHERE EmployeeID =2)



SELECT employeeid, lastname, hiredate
FROM employees
WHERE hiredate <(SELECT hiredate
				FROM employees
				WHERE reportsto IS NULL)


SELECT unitprice
FROM products
WHERE productname = 'alice mutton'


SELECT *
FROM products
WHERE unitprice >39



SELECT p.*,alice.unitprice
FROM products p JOIN products alice
ON alice.productname = 'alice mutton'
WHERE p.UnitPrice > alice.UnitPrice



SELECT *
FROM products
WHERE unitprice >(SELECT unitprice
					FROM products
					WHERE productname = 'alice mutton')



SELECT *
FROM products
WHERE CategoryID = (SELECT categoryid
					FROM Categories
					WHERE categoryname = 'seafood')



SELECT *
FROM products
WHERE CategoryID = (SELECT categoryid
					FROM Categories
					WHERE categoryname = 'seafud')



--Conversion failed when converting date and/or time from character string.

SELECT employeeid, lastname, hiredate
FROM employees 
WHERE hiredate <(SELECT LastName
				FROM employees 
				WHERE EmployeeID =2)



--Only one expression can be specified in the select list when the subquery is not introduced with EXISTS.

SELECT employeeid, lastname, hiredate
FROM employees 
WHERE hiredate <(SELECT LastName,HireDate
				FROM employees 
				WHERE EmployeeID =2)


SELECT *
FROM products
WHERE CategoryID = (SELECT categoryid
					FROM Categories
					WHERE categoryname = 'seafood')
AND UnitPrice >(SELECT AVG(unitprice)
				FROM products)


SELECT *
FROM products
WHERE CategoryID = (SELECT categoryid
					FROM Categories
					WHERE categoryname = 'seafood')
AND UnitPrice >(SELECT AVG(unitprice)
				FROM products
				WHERE categoryid = (SELECT categoryid
									FROM Categories
									WHERE categoryname = 'seafood'))


SELECT *
FROM products
WHERE UnitPrice >(SELECT AVG(unitprice)
				FROM products
				WHERE categoryid = (SELECT categoryid
									FROM Categories
									WHERE categoryname = 'seafood'))



--The ORDER BY clause is invalid in views, inline functions, derived tables, subqueries, and common table expressions, unless TOP, OFFSET or FOR XML is also specified.

SELECT *
FROM products
WHERE unitprice >(SELECT unitprice
					FROM products
					WHERE productname = 'alice mutton'
					ORDER BY UnitPrice)


SELECT *
FROM products
WHERE unitprice >(SELECT unitprice
					FROM products
					WHERE productname = 'alice mutton')
ORDER BY UnitPrice


SELECT *
FROM products
WHERE unitprice >(SELECT top 1 unitprice
					FROM products
					WHERE categoryid = 5
					ORDER BY UnitPrice DESC)


SELECT *
FROM products
WHERE unitprice >(SELECT MAX(unitprice)
					FROM products
					WHERE categoryid = 5
					)

---Subquery returned more than 1 value. This is not permitted when the subquery follows =, !=, <, <= , >, >= or when the subquery is used as an expression.

SELECT *
FROM products
WHERE unitprice >(SELECT unitprice
					FROM products
					WHERE categoryid = 5
					)

---Multiple row s.q.
---Subquery can returned more than 1 value
---IN , NOT IN , ANY ,ALL , EXISTS , NOT EXISTS


SELECT *
FROM products
WHERE unitprice =(SELECT unitprice
					FROM products
					WHERE categoryid = 5
					)

---IN ( = , OR)
SELECT *
FROM products
WHERE unitprice IN (SELECT unitprice
					FROM products
					WHERE categoryid = 5
					)



SELECT *
FROM products
WHERE unitprice = (SELECT unitprice
					FROM products
					where productid = 3)

---Subquery returned more than 1 value
SELECT *
FROM products
WHERE unitprice = (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))


SELECT *
FROM products
WHERE unitprice IN (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))




SELECT *
FROM products
WHERE unitprice NOT IN (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))

SELECT *
FROM customers
WHERE customerid IN (SELECT customerid
					FROM orders)

SELECT C.*
FROM customers C JOIN Orders o
ON C.CustomerID = O.CustomerID





SELECT DISTINCT C.*
FROM customers C JOIN Orders o
ON C.CustomerID = O.CustomerID


SELECT *
FROM customers
WHERE customerid NOT IN (SELECT customerid
					FROM orders)



SELECT *
FROM employees
WHERE employeeid IN (SELECT reportsto
					FROM employees)


SELECT *
FROM employees
WHERE employeeid not IN (SELECT reportsto
					FROM employees
					WHERE reportsto IS NOT NULL)


---CORRELATED S.Q.

SELECT *
FROM employees e
WHERE EMPLOYEEID  IN (SELECT e.reportsto
					FROM employees e1)


SELECT *
FROM employees e
WHERE EMPLOYEEID =reportsto

---EXISTS


SELECT *
FROM customers
WHERE customerid IN (SELECT customerid
					FROM orders)

SELECT *
FROM customers C
WHERE EXISTS (SELECT customerid
					FROM orders O
					WHERE C.CustomerID = O.CustomerID )


SELECT *
FROM customers C
WHERE EXISTS (SELECT *
					FROM orders O
					WHERE C.CustomerID = O.CustomerID )

SELECT *
FROM customers C
WHERE EXISTS (SELECT 1
					FROM orders O
					WHERE C.CustomerID = O.CustomerID )


SELECT *
FROM customers C
WHERE EXISTS (SELECT 'Moshe'
					FROM orders O
					WHERE C.CustomerID = O.CustomerID )


SELECT *
FROM customers C
WHERE NOT EXISTS (SELECT customerid
					FROM orders O
					WHERE C.CustomerID = O.CustomerID )


SELECT *
FROM employees
WHERE employeeid IN (SELECT reportsto
					FROM employees)

SELECT *
FROM employees O
WHERE EXISTS (SELECT 1
					FROM employees I
					WHERE o.EmployeeID= i.ReportsTo )



SELECT *
FROM employees O
WHERE NOT EXISTS (SELECT 1
					FROM employees I
					WHERE o.EmployeeID= i.ReportsTo )



---ANY
--->=ANY  (>,OR), <=ANY  (<, OR)

--Subquery returned more than 1 value
SELECT *
FROM products
WHERE unitprice >= (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))


SELECT *
FROM products
WHERE unitprice >=ANY (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))


SELECT *
FROM products
WHERE unitprice >= (SELECT MIN(unitprice)
					FROM products
					where productid IN( 1,3,10,20))

SELECT *
FROM products
WHERE unitprice >ANY (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))


SELECT *
FROM products
WHERE unitprice <=ANY (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))


SELECT *
FROM products
WHERE unitprice <ANY (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))


---ALL
--->ALL , <=ALL


SELECT *
FROM products
WHERE unitprice >=ALL (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))

SELECT *
FROM products
WHERE unitprice >= (SELECT MAX(unitprice)
					FROM products
					where productid IN( 1,3,10,20))


SELECT *
FROM products
WHERE unitprice <=ALL (SELECT unitprice
					FROM products
					where productid IN( 1,3,10,20))




---S.Q. HAVING

SELECT AVG(unitprice)
FROM Products


SELECT categoryid ,AVG(unitprice)
FROM Products
GROUP BY categoryid
HAVING AVG(unitprice)>(	SELECT AVG(unitprice)
						FROM Products)




SELECT employeeid, lastname, hiredate
FROM employees
WHERE hiredate <(SELECT hiredate
				FROM employees
				WHERE EmployeeID =2)



SELECT employeeid, lastname, hiredate
FROM employees e1
WHERE EXISTS (SELECT 1
				FROM employees e2
				WHERE e2.EmployeeID =2
				AND e1.HireDate <e2.HireDate)

SELECT e1.employeeid, e1.lastname, e1.hiredate, e2.LastName , e2.HireDate
FROM employees e1 JOIN employees e2
ON e2.EmployeeID =2
AND e1.HireDate <e2.HireDate




---S.Q. FROM


SELECT ProductID , ProductName , UnitPrice 
, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
FROM Products
WHERE AfterTax >50



SELECT ProductID , ProductName , UnitPrice 
, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
FROM Products
WHERE CAST(ROUND(UnitPrice *1.17,0) AS INT) >50


SELECT *
FROM (SELECT ProductID , ProductName , UnitPrice 
		, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
	  FROM Products ) P
WHERE AfterTax >50



SELECT p.*
,CASE WHEN AfterTax <=20 THEN AfterTax *0.9
	  ELSE AfterTax
end
FROM (SELECT ProductID , ProductName , UnitPrice 
		, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
	  FROM Products ) P
WHERE p.AfterTax >50



SELECT AVG( AfterTax) 
FROM (SELECT ProductID , ProductName , UnitPrice 
		, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
	  FROM Products ) P


SELECT CategoryID , AVG( AfterTax) 
FROM (SELECT ProductID , ProductName ,categoryid, UnitPrice 
		, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
	  FROM Products ) P
GROUP BY categoryid


SELECT p.CategoryID,c.CategoryName , AVG( p.AfterTax) 
FROM (SELECT ProductID , ProductName ,categoryid, UnitPrice 
		, CAST(ROUND(UnitPrice *1.17,0) AS INT) AS AfterTax
	  FROM Products ) P JOIN categories c
ON p.CategoryID = c.CategoryID
GROUP BY p.CategoryID,c.CategoryName



SELECT * FROM P