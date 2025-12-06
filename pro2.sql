--- project 2 --- 

use AdventureWorks2019
---1---

SELECT ProductID,
		name,
		Color,
		ListPrice,
		Size
FROM Production.Product
	WHERE ProductID  NOT IN (SELECT d.ProductID
							FROM Sales.SalesOrderHeader h
							JOIN  Sales.SalesOrderDetail d
							ON h.salesorderid= d.salesorderid)

---2---
/*
update sales.customer set personid=customerid
 where customerid <=290
update sales.customer set personid=customerid+1700
 where customerid >= 300 and customerid<=350
update sales.customer set personid=customerid+1700
 where customerid >= 352 and customerid<=701
 */

SELECT C.CustomerID,
	   CASE WHEN LastName IS NULL THEN 'Unknown'
			ELSE lastname END Lastname,
		CASE WHEN FirstName IS NULL THEN 'Unknown'
			ELSE FirstName END FirstName
FROM Sales.Customer AS C
LEFT JOIN  Person.Person AS P
	ON C.PersonID = P.BusinessEntityID
	WHERE C.CustomerID NOT IN (SELECT CustomerID FROM Sales.SalesOrderHeader)
ORDER BY CustomerID 

---3---

SELECT TOP 10 H.CustomerID, 
			  P.LastName,p.FirstName, 
			  COUNT (*) CountOfOrders
FROM Sales.SalesOrderHeader h
JOIN Sales.Customer	C
	ON H.CustomerID = C.CustomerID
JOIN Person.Person AS P
	ON C.PersonID = P.BusinessEntityID
GROUP BY H.CustomerID,P.LastName,P.FirstName
ORDER BY CountOfOrders DESC 

---4---

SELECT P.FirstName, 
		P.LastName ,
		H.JobTitle,
		H.HireDate,
		COUNT(H.BusinessEntityID) OVER(PARTITION BY H.JobTitle)
FROM HumanResources.Employee H
JOIN person.person P
	ON P.BusinessEntityID = H.BusinessEntityID

---5--- 

WITH CTE1
AS
(SELECT S.SalesOrderID,
		S.CustomerID,
		P.LastName,
		P.FirstName,
		OrderDate,
		LAG(OrderDate,1)OVER(PARTITION BY S.CustomerID ORDER BY orderdate) AS 'PreviousOrder',
		RANK () OVER (PARTITION BY S.CustomerID ORDER BY OrderDate DESC) AS rn,
		Persontype
FROM Sales.SalesOrderHeader AS S 
JOIN Sales.Customer AS C
	ON S.CustomerID = C.CustomerID
JOIN Person.Person AS P 
	ON Businessentityid=C.Personid
GROUP BY S.SalesOrderID,S.CustomerID,P.LastName,P.FirstName,OrderDate,Persontype )


SELECT CTE.SalesOrderID,
	CTE.CustomerID,
	CTE.LastName,
	CTE.FirstName,
	CTE.OrderDate,
	CTE.PreviousOrder
FROM CTE1 AS CTE
WHERE RN=1
ORDER BY CTE.Persontype DESC


---6---

SELECT YEAR,
		SalesOrderID,
		LastName,
		FirstName,
		Total
FROM (SELECT YEAR,
			SalesOrderID,
			LastName,
			FirstName,
			Total,
			ROW_NUMBER() OVER(PARTITION BY YEAR ORDER BY Total DESC)as R
	  FROM (SELECT YEAR (H.OrderDate) AS YEAR,
				  H.SalesOrderID,
				  P.LastName,
				  P.FirstName,
				  SUM (D.LineTotal) AS Total 
			FROM Sales.SalesOrderHeader H
			JOIN Sales.SalesOrderDetail D
				ON H.SalesOrderID = D.SalesOrderID
			JOIN Sales.Customer as C
				ON C.CustomerID=H.CustomerID
			JOIN Person.Person P
				ON C.PersonID=P.BusinessEntityID
			GROUP BY YEAR (H.OrderDate),H.SalesOrderID,P.LastName,P.FirstName
			)A
	 )B
Where r=1

---7---

WITH TABLE1
AS
(SELECT 
	YEAR(OrderDate) YY,
	MONTH(OrderDate) MM,
	COUNT(SalesOrderID)OVER(PARTITION BY YEAR(OrderDate),MONTH(OrderDate)) numoforders 
FROM Sales.SalesOrderHeader
)

SELECT MM , [2011],[2012],[2013],[2014]
FROM (
		SELECT * 
		FROM TABLE1
		) AS T
	PIVOT (
			COUNT(numoforders)
			FOR YY IN ([2011],[2012],[2013],[2014])
			)AS pivottbl
	ORDER BY MM

---8---

SELECT YEAR,CAST(MONTH AS VARCHAR) AS MONTH,
			Total,
			SUM(Total)over(PARTITION BY YEAR ORDER BY MONTH ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS "Money"
FROM (SELECT YEAR(OrderDate) AS 'YEAR',
			 MONTH(OrderDate) as 'Month',
			 SUM (SubTotal)as 'Total'
	  FROM sales.salesorderheader
			GROUP BY YEAR(OrderDate),
			MONTH(OrderDate)
	  ) H
UNION 
SELECT YEAR(OrderDate) AS 'YEAR',
	  'grand_total',
	   NULL,
	   SUM(SubTotal) AS 'Total'
FROM sales.salesorderheader 
GROUP BY YEAR(OrderDate)
ORDER BY 'YEAR','Money'

---9---

SELECT  D.NAME DepartmentName,
		E.BusinessEntityID "Employee'sID",
		CONCAT(P.FirstName,' ', P.LastName) AS "Employee'sFullName",
		E.HireDate,
		DATEDIFF(M,HireDate,GETDATE()) Seniority,
		LAG(CONCAT(P.FirstName,' ', P.LastName),1)OVER(PARTITION BY D.NAME ORDER BY HireDate) AS 'PreviousEmpName',
		LAG(E.HireDate,1)OVER(PARTITION BY D.NAME ORDER BY HireDate) AS 'PreviousEmpDate',
		DATEDIFF(DD,LAG(E.HireDate,1)OVER(PARTITION BY D.NAME ORDER BY HireDate),HireDate) DiffDays
FROM HumanResources.Employee E
JOIN Person.Person P 
	ON P.BusinessEntityID=E.BusinessEntityID
JOIN HumanResources.EmployeeDepartmentHistory DH
	ON DH.BusinessEntityID=E.BusinessEntityID
JOIN HumanResources.Department D
	ON D.DepartmentID=DH.DepartmentID
WHERE DH.ENDDate IS NULL
ORDER BY DepartmentName,HireDate DESC

---10---

SELECT HireDate,
	   DepartmentID,
	   STRING_AGG(CAST( P.BusinessEntityID AS VARCHAR)+' ' +LastName +' ' + FirstName,',') a
FROM HumanResources.Employee E
JOIN Person.Person P
	ON E.BusinessEntityID=P.BusinessEntityID
JOIN HumanResources.EmployeeDepartmentHistory D
	ON D.BusinessEntityID=P.BusinessEntityID
WHERE D.ENDDate IS NULL
GROUP BY HireDate,DepartmentID
ORDER BY HireDate




