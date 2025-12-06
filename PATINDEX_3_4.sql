-----PATHINDEX

/*
Definition and Usage
The PATINDEX() function returns the position of a pattern in a string.

If the pattern is not found, this function returns 0.

--SYNTAX
--PATINDEX(%pattern%, string)
% - Match any string of any length (including 0 length)
_ - Match one single character
[] - Match any characters in the brackets, e.g. [xyz]
[^] - Match any character not in the brackets, e.g. [^xyz]
*/

SELECT    PATINDEX('%ern%', 'SQL Pattern Index') position;
SELECT    PATINDEX('%f__ction%', 'SQL Server String Function') position;
SELECT  PATINDEX('%[^a-z,0-9,@,.,_]%','@firstvalidemail.com') AS validEmail


USE AdventureWorks2019

SELECT TOP (1000) [AddressID], [AddressLine1],PATINDEX('%[0-9]%', AddressLine1)
FROM [Person].[Address]
WHERE PATINDEX('%[0-9]%', AddressLine1) =0


SELECT  [AddressID], [AddressLine1]
,PATINDEX('%[A-Z]%', AddressLine1)
FROM [Person].[Address]
WHERE PATINDEX('%[A-Z]%', AddressLine1) = 1


use Northwind

select * from Products

select ProductID, ProductName,QuantityPerUnit
,PATINDEX('%pkgs%',QuantityPerUnit)
from Products
where PATINDEX('%pkgs%',QuantityPerUnit)>0


SELECT lastname , HomePhone, patindex('%[0-9][0-9][0-9])%',HomePhone)
FROM employees;


SELECT lastname , HomePhone, patindex('%[0-9][0-9][0-9])%',HomePhone)
FROM employees
WHERE patindex('%[0-9][0-9][0-9])%',HomePhone)>0


USE tempdb
GO 

IF OBJECT_ID('dbo.customers', 'U') IS NOT NULL  DROP TABLE dbo.customers
GO
CREATE TABLE customers 
(INDX INT IDENTITY ,Customername varchar(100))    
GO     

     
INSERT INTO customers 
VALUES    ('Futrelle, Mrs. Jacques Heath (Lily May Peel)	female	11380387'),    
          ('Moran, Mr. James	3087743 male'),    
          ('Nasser, Mrs. Nicholas 10237736(Adele Achem)	female'),    
          ('Vestrom, Miss. Hulda Amanda Adolfina 350406 female '),    
          ('248698 Beesley, Mr. Lawrence	male'),    
          ('Lennon, 23370371 Mr. Denis	male')    
GO    

SELECT * FROM customers;  

SELECT *     
    , PATINDEX('%[0-9]%',Customername) AS "Start Position"  
	,PATINDEX('%[0-9]_[a-z]%',Customername) AS "End Position" 
	,LEN(customername) AS "Length"

FROM customers ;   


SELECT *     
    , PATINDEX('%[0-9]%',Customername) AS "Start Position"  
	,PATINDEX('%[0-9]_[a-z]%',Customername) AS "End Position" 
	,LEN(customername) AS "Length"
	,CASE WHEN PATINDEX('%[0-9]_[a-z]%',Customername)=0 THEN LEN (customername) 
		  ELSE PATINDEX('%[0-9]_[a-z]%',Customername)
	 END AS "End Position Full"
FROM customers ; 

WITH IDNUMBER 
AS
(SELECT *     
    , PATINDEX('%[0-9]%',Customername) AS "Start Position"  
	,PATINDEX('%[0-9]_[a-z]%',Customername) AS "End Position" 
	,CASE WHEN PATINDEX('%[0-9]_[a-z]%',Customername)=0 THEN LEN (customername) 
		  ELSE PATINDEX('%[0-9]_[a-z]%',Customername)+1 
	 END AS "End Position Full"
  FROM customers)
  SELECT Customername , SUBSTRING(Customername,[Start Position] ,[End Position Full]-[Start Position] ) AS ID
  FROM IDNUMBER;


  ALTER TABLE Customers
  ADD ID VARCHAR(20);

  select * from customers;
  
WITH IDNUMBER 
AS
(SELECT *     
    , PATINDEX('%[0-9]%',Customername) AS "Start Position"  
	,PATINDEX('%[0-9]_[a-z]%',Customername) AS "End Position" 
	,CASE WHEN PATINDEX('%[0-9]_[a-z]%',Customername)=0 THEN LEN (customername) 
		  ELSE PATINDEX('%[0-9]_[a-z]%',Customername)+1 
	 END AS "End Position Full"
  FROM customers)
  UPDATE Customers 
  SET ID = (  SELECT  SUBSTRING(Customername,[Start Position] ,[End Position Full]-[Start Position] ) 
				FROM IDNUMBER 
				WHERE customers.indx=IDNUMBER.indx);

  select * from customers;


  GO
WITH cte
as
(
  
SELECT *     
    , PATINDEX('%[0-9]%',Customername) AS "Start Position"  
	,PATINDEX('%[0-9]_[a-z]%',Customername) AS "End Position" 
	,LEN(customername) AS "Length"
	,CASE WHEN PATINDEX('%[0-9]_[a-z]%',Customername)=0 THEN LEN (customername) 
		  ELSE PATINDEX('%[0-9]_[a-z]%',Customername)
	 END AS "End Position Full"
FROM customers)
SELECT Customername,[End Position]-[Start Position]
FROM CTE; 
