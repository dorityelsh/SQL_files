---PARSENAME

/*
PARSENAME function returns the specific part of given string(object name). 
object name may contains string like object name,owner name, database name and server name.

--Syntax

PARSENAME('NameOfStringToParse',PartIndex)
*/



--To get object name use part index 1

SELECT @@SERVERNAME


SELECT * FROM master.sys.databases

SELECT PARSENAME('ServerName.DatabaseName.SchemaName.ObjectName',1)  "ObjectName"
SELECT PARSENAME('[1012-1111].SchoolDatabase.school.Student',1)      "Student"
--To get schema name use part index 2

SELECT PARSENAME('ServerName.DatabaseName.SchemaName.ObjectName',2)  "SchemaName"
SELECT PARSENAME('[1012-1111].SchoolDatabase.school.Student',2)     "school"
--To get database name use part index 3

SELECT PARSENAME('ServerName.DatabaseName.SchemaName.ObjectName',3)"DatabaseName"
SELECT PARSENAME('[1012-1111].SchoolDatabase.school.Student',3)    "SchoolDatabase`"

--To get server name use part index 4

SELECT PARSENAME('ServerName.DatabaseName.SchemaName.ObjectName',4) "ServerName"
SELECT PARSENAME('[1012-1111].SchoolDatabase.school.Student',4)     "[1012-1111]"

SELECT @@SERVERNAME;
SELECT * FROM master.sys.databases;

use AdventureWorks2019

SELECT name , SCHEMA_name(schema_id) 
FROM SYS.objects
WHERE name LIKE '%passw%'
and type ='u';

DROP TABLE PATH_TABLE;

WITH addpath (FULL_PATH_NAME)
as
(SELECT CONCAT(@@Servicename COLLATE Hebrew_CI_AS,'.',
			 (select name from sys.databases where database_id =9)
				, '.',(SELECT SCHEMA_name(schema_id)  FROM SYS.objects WHERE name LIKE '%passw%' and type ='u' )
				,'.',(SELECT name FROM SYS.objects WHERE name LIKE '%passw%' and type ='u' ))
)			
SELECT *
INTO PATH_TABLE
FROM addpath;

SELECT * FROM PATH_TABLE

SELECT PARSENAME(full_path_name ,1) objectname
	  ,PARSENAME(full_path_name ,2) schemaname
	 , PARSENAME(full_path_name ,3) dbname
	 ,PARSENAME(full_path_name ,4) servername
FROM PATH_TABLE

SELECT *
FROM SYS.objects
ORDER BY type



SELECT *
FROM SYS.tables


SELECT *
FROM SYS.views


USE NORTHWIND

SELECT *
FROM sys.objects
where type='u'

SELECT *
FROM sys.all_columns


SELECT c.name,o.name,o.object_id
FROM sys.all_columns c join sys.objects o
ON c.object_id = o.object_id
where o.type='u'
AND o.object_id = 581577110

select PARSENAME('192.168.136.1',1)
select PARSENAME('192.168.136.1',2)
select PARSENAME('192.168.136.1',3)
select PARSENAME('192.168.136.1',4)



SELECT 'Nachman Cohen Meuman',
		'Nachman Meuman'