---NULLIF



/*

Returns a null value if the two specified expressions are equal

--syntaxsql
NULLIF ( expression , expression )  


*/

SELECT NULLIF(1,1)

SELECT NULLIF(2,1)

USE NORTHWIND

SELECT lastname, LEN(lastname) AS LEN_LN, firstname , len(firstname) LEN_FN
,NULLIF(LEN(lastname),len(firstname))
FROM employees

SELECT NULLIF





---COALESCE 
/*

SYNTAX
COALESCE ( expression [ ,...n ] )   
*/


SELECT COALESCE(null,2,3,4,5)
SELECT COALESCE(1,null,3,4,5)


SELECT COALESCE(null,null,3,4,5)


SELECT CustomerID
,region
,fax
,phone
,COALESCE(region ,fax,phone,'0')
FROM Customers

SELECT CustomerID
,region
,fax
--,phone
,COALESCE(region ,fax,'0')
FROM Customers
WHERE COALESCE(region ,fax,'0')='0'