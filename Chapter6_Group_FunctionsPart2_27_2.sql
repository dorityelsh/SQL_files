SELECT country, city , customerid
FROM Customers


SELECT COUNT(customerid)
FROM Customers


SELECT country ,COUNT(customerid)
FROM Customers
GROUP BY country


SELECT country ,city, COUNT(customerid)
FROM Customers
GROUP BY country ,city


SELECT country ,city, customerid, COUNT(customerid)
FROM Customers
GROUP BY country ,city, customerid


SELECT categoryid, unitprice
FROM products
ORDER BY 1


SELECT AVG(unitprice)
FROM products



SELECT categoryid, AVG(unitprice)
FROM products
WHERE unitprice>40
GROUP BY categoryid



SELECT categoryid, supplierid,productid, AVG(unitprice), count(*)
FROM products
--WHERE unitprice>40
GROUP BY categoryid, supplierid,productid


SELECT c.CustomerID , c.CompanyName , o.orderid
FROM Customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
ORDER BY orderid 




SELECT c.CustomerID , c.CompanyName , COUNT(o.orderid)
FROM Customers c  JOIN orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID , c.CompanyName




SELECT c.CustomerID , c.CompanyName , COUNT(o.orderid) COUNT_ORDERS1, COUNT(o.customerid) cr2,count(c.customerid) cr3 , count(*) cr4
FROM Customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID , c.CompanyName
ORDER BY COUNT_ORDERS1


SELECT  c.CustomerID, count(o.OrderID)FROM dbo.Orders o RIGHT JOIN dbo.Customers c	  ON o.CustomerID = c.CustomerIDGROUP BY  c.CustomerIDORDER BY count(o.OrderID)



SELECT c.CustomerID , c.CompanyName , o.orderid, isnull(o.orderid ,0)
FROM Customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
ORDER BY orderid 


SELECT c.CustomerID , c.CompanyName , COUNT(o.orderid) COUNT_ORDERS1, COUNT(isnull(o.orderid ,0)) cr2
FROM Customers c LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID , c.CompanyName
ORDER BY COUNT_ORDERS1


