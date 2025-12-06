---Replicate
/*
The REPLICATE function is used to replicate a string a specified number of times.

Syntax
REPLICATE(expression, numberOfRepetitions)
*/

SELECT REPLICATE('Hello world', 2) as msg;
SELECT REPLICATE(2,8) as msg;

SELECT '345667778'
,LEN('345667778')-3
,LEN('345667778')
,REPLICATE('*',LEN('345667778' ) -(LEN('345667778' )-3) )
,CONCAT(LEFT('345667778' ,LEN('345667778' )-3),REPLICATE('*',LEN('345667778' ) -(LEN('345667778' )-3) ))

----STUFF
/*
---The STUFF function is used to insert a string into another string at a specified start location and with a specified length.
--SYNTAX
STUFF(expression, startPosition, length, expression_to_replace)
*/

SELECT STUFF('Hello world', 7, 5, 'MSSQLTIPS') as msg 

--If the startPosition or length is negative, the STUFF function will return a NULL value.
SELECT STUFF('Hello world', -7, 5, 'MSSQLTIPS') as msg 

---Use STUFF Function to Insert Values from a Table Column

USE AdventureWorks2019

select *
FROM [Person].[EmailAddress]
order by EmailAddress

SELECT[EmailAddress], STUFF([EmailAddress], PATINDEX('%@%',EmailAddress) , 1, '&') as msg 
FROM [Person].[EmailAddress]

---Using STUFF to Mask Data

SELECT EmailAddress
	, STUFF(EmailAddress,1,CHARINDEX('@',EmailAddress)-1,REPLICATE('*',CHARINDEX('@',EmailAddress)-1))
FROM [Person].[EmailAddress]


--Using STUFF to Add to a String


select e.EmailAddress, p.LastName
FROM [Person].[EmailAddress] e join Person.Person p
ON E.BusinessEntityID = P.BusinessEntityID
order by EmailAddress

SELECT EmailAddress
	, STUFF(EmailAddress,1,CHARINDEX('@',EmailAddress)-1,REPLICATE('*',CHARINDEX('@',EmailAddress)-1))
FROM [Person].[EmailAddress]



select p.LastName, e.EmailAddress
,CHARINDEX('@',EmailAddress) 
,STUFF( e.EmailAddress , 1,CHARINDEX('@',EmailAddress) -1,LOWER(LEFT(p.lastname,4)))
FROM [Person].[EmailAddress] e join Person.Person p
ON E.BusinessEntityID = P.BusinessEntityID
order by EmailAddress
