---Chapter 14 --- Views

use Northwind

SELECT *
FROM Invoices


select * from [Category Sales for 1997]



SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID

GO

CREATE VIEW cust_orders
AS
SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID




SELECT * FROM cust_orders


SELECT * FROM cust_orders


SELECT COUNTRY, COUNT(*) 
FROM cust_orders
GROUP BY COUNTRY


SELECT CompanyName, COUNT(*) 
FROM cust_orders
GROUP BY CompanyName
ORDER BY 2


SELECT * FROM cust_orders
WHERE country ='usa'

go

ALTER VIEW [dbo].[cust_orders]
AS
SELECT o.OrderID , o.OrderDate 
	,o.CustomerID, c.CompanyName,c.Phone,c.Country
	,o.EmployeeID ,e.LastName +' '+ e.FirstName AS FullName
	,UnitPrice*OD.Quantity*(1-OD.Discount) as TotalAfterDiscount
FROM customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
	LEFT JOIN Employees e
ON e.EmployeeID = o.EmployeeID
	 LEFT JOIN [Order Details] od
ON od.OrderID = o.OrderID



SELECT * FROM cust_orders


SELECT CompanyName , TotalAfterDiscount
FROM cust_orders


SELECT CompanyName , SUM(TotalAfterDiscount)
FROM cust_orders
GROUP BY CompanyName