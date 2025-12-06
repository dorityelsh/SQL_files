----CHAPTER 1---- SELECT

-------1--------

SELECT *
FROM Orders

---------2--------

select *
from Employees

---------3--------

SELECT Country,Region, HireDate, FirstName
FROM Employees

---------4--------

SELECT  OrderDate, OrderID,CustomerID
FROM Orders

---------5--------

SELECT ProductID prod, ProductName pronm, UnitPrice untpr
FROM Products

---------6--------
SELECT Address 'add',  city ct, region reg 
FROM Employees

---------7--------

SELECT CustomerID, Address+' ' +City 'full adrees' 
FROM Customers

---------8--------

SELECT FirstName+' '+LastName "full name" , BirthDate+8 "birth date", ReportsTo as #manager 
FROM Employees

---------9--------

SELECT distinct City
FROM Employees

---------10--------

SELECT distinct Country
FROM Employees

---------11--------

SELECT distinct Title
FROM Employees

---------12--------

SELECT Country,City
FROM Customers

SELECT DISTINCT Country, City 
FROM Customers

---------13--------

SELECT FirstName, BirthDate, BirthDate+5
FROM Employees

---------14--------

SELECT ProductName, UnitPrice, UnitPrice+10
FROM Products

---------15--------

SELECT ProductID, ProductName, UnitPrice, UnitPrice*1.65 newprice , UnitsInStock, UnitsInStock-UnitsOnOrder  cal 
FROM Products

---------16--------

SELECT ProductID, ProductName, (UnitsInStock-UnitsOnOrder)*UnitPrice value
FROM Products
