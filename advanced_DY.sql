-- WEHRE\ORDER BY-- 
use Northwind
--1--
SELECT top 1 with ties  * 
FROM Orders
where year(OrderDate)=1997
order by OrderDate desc
--2--
select * from Products
order by UnitPrice desc offset 9 rows fetch next 6 rows only

-- Scalar function -- 
--1--
select concat (cast (EmployeeID as int),' ' , LastName, ' ' , FirstName) id, 
convert (date,BirthDate) "birthdate",
DATEDIFF(yy,hiredate,getdate())"Seniority",
lower (concat (left (lastname,4),right(firstname,3),'@gamil.com')) mail,
SUBSTRING(homephone, 2,CHARINDEX(')',homephone)-2) "Area code",
SUBSTRING (homephone,CHARINDEX(')',homephone)+2,LEN(homephone)) phone
from Employees

--2--

select EmployeeID,LastName,isnull(cast (ReportsTo as varchar (10)),'no manager') reportsto from Employees

--condition functions -- 
--1--
select EmployeeID, LastName,HireDate,
CASE reportsto WHEN 2 THEN 'Fuller'
				  WHEN 5 THEN 'Buchanan'
				  ELSE 'Big boss' end as manager
from Employees
 
 --2--
 select OrderID,ProductID,(UnitPrice*Quantity) "total pice",
 cast(case when UnitPrice*Quantity<1000 then UnitPrice*Quantity
		when UnitPrice*Quantity<=3000 then  UnitPrice*Quantity*0.9
		when UnitPrice*Quantity<=5000 then  UnitPrice*Quantity*0.8
		else UnitPrice*Quantity*0.7 
		end as NUMERIC(8,2))-- "price after discount" 
 from [Order Details]

 --3--
 select ProductID,ProductName,SupplierID,UnitPrice,UnitsInStock,
 discoant= case when SupplierID=12 and UnitsInStock>20 then '30%' end
 from Products 

 --option 2-- 
  select ProductID,ProductName,SupplierID,UnitPrice,UnitsInStock,
 discoant= IIF((SupplierID=12 and UnitsInStock>20),UnitPrice*07,UnitPrice)
 from Products 


 --4--

 select OrderID,OrderDate, CustomerID,
 apol= case when DATEDIFF(dd,Orderdate,RequiredDate)>28 then 'sorry' end
 from orders

 --5--

 select orderid, concat (left(customerid,2),CAST(orderid as varchar (10))),
 year(OrderDate),datediff(yy,orderdate,getdate()),
 msg = case when datediff(yy,orderdate,getdate())>18 then 'not avalible'
		else 'avalible' end
from orders 
where (customerid like '%[A-F]%'
or customerid like '%[t-z]%')
and DATEPART(Q,OrderDate) in (1,3)
order by year(OrderDate),OrderID

--join tables--
--1--
select OrderID,p.ProductID,p.ProductName,p.UnitPrice
from  [Order Details] o
 join Products p
on o.ProductID=p.ProductID

--2--


--Group functions--

--1--
select c.CategoryID,CategoryName, count(*) "count", avg(unitprice) avarage
from Categories c
join Products p
on p.CategoryID=c.CategoryID
where c.CategoryID <6
group by c.CategoryID,CategoryName
having count(*)>10 
order by avarage

--2--

select c.CustomerID,CompanyName,Phone,COUNT(*) ordersnum
from Customers c
 left join Orders o
on o.CustomerID = c.CustomerID
group by c.CustomerID,CompanyName,Phone

--3--


select c.CustomerID,CompanyName,Phone,COUNT(*) ordersnum
from Customers c
 left join Orders o
on o.CustomerID = c.CustomerID
group by c.CustomerID,CompanyName,Phone
having COUNT(OrderID)=0 


--4--

select c.CustomerID,CompanyName,Phone,COUNT(*) ordersnum,
isnull(sum(od.Quantity*od.UnitPrice),0) total
from Customers c
left join Orders o
on o.CustomerID = c.CustomerID
left join [Order Details] od
on o.OrderID=od.OrderID
group by c.CustomerID,CompanyName,Phone
order by 4

--5--

select 
