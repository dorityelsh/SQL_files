--- CTE 


WITH tbl1 (id)
AS (SELECT 1)
SELECT *
FROM tbl1;


WITH 
tbl1 (id)
AS (SELECT 1),
tbl2 (id)
AS
(SELECT 2)

SELECT *
FROM tbl1;




WITH 
tbl1 (id)
AS (SELECT 1),
tbl2 (id)
AS
(SELECT 2)

SELECT *
FROM tbl2;




WITH 
tbl1 (id)
AS (SELECT 1),
tbl2 (id)
AS
(SELECT 2)

SELECT *
FROM tbl1
UNION 
SELECT *
FROM tbl2;





WITH 
tbl1 (id)
AS (SELECT 1),
tbl2 (id)
AS
(SELECT 2
 union 
 SELECT *
 FROM tbl1)

SELECT *
FROM tbl2;



WITH 
cte1 (txt)
AS
(SELECT 'Hello'),
cte2 (txt)
AS
(SELECT 'World'),
cte3 (txt_all)
AS
(SELECT  cte1.txt+' '+cte2.txt
FROM cte1 CROSS JOIN cte2)
SELECT *
FROM cte3;

use northwind
SELECT count(*)
FROM orders;

SELECT YEAR(orderdate) AS YY, count(*)
FROM orders
GROUP BY YEAR(orderdate);


WITH c1 (COUNT_ALL)
AS
(SELECT count(*)
FROM orders),
C2( YY ,count_by_year)
AS
(SELECT YEAR(orderdate), count(*)
FROM orders
GROUP BY YEAR(orderdate))
SELECT *
FROM C2
UNION 
SELECT null,COUNT_ALL
FROM c1;

---Recursive CTE

---The statement terminated. The maximum recursion 100 has been exhausted before statement completion.

WITH cte (num)
AS
(SELECT 1
 UNION ALL
 SELECT num+1
 FROM cte
 )
 SELECT *
 FROM cte;



 
WITH cte (num)
AS
(SELECT 1 --Anchor
 UNION ALL
 SELECT num+1 --Anchor + value
 FROM cte
 WHERE num <10
 )
 SELECT *
 FROM cte;


 WITH cte (num)
AS
(SELECT 1 --Anchor
 UNION ALL
 SELECT num+1 --Anchor + value
 FROM cte
 WHERE num <LEN('Hello World')
 )
 SELECT *
 FROM cte;

 /*
 *
 **
 ***
 ****
 */

 SELECT replicate('*' ,5);
 SELECT replicate('*' ,1);


 WITH NUM (ID , Letter)
 AS
 (SELECT 1,CAST(replicate('*' ,1) AS VARCHAR(5))
  UNION ALL
  SELECT id+1 , CAST(REPLICATE('*',id+1) AS VARCHAR(5))
  FROM NUM
  WHERE id <5
  )
  SELECT *
  FROM num;



 WITH NUM (ID , Letter)
 AS
 (SELECT 1,CAST(replicate('*' ,1) AS VARCHAR(5))
  UNION ALL
  SELECT id+1 , CAST(REPLICATE('*',id+1) AS VARCHAR(5))
  FROM NUM
  WHERE id <5
  )
  SELECT Letter
  FROM num;

  SELECT 'Nachman Meuman'
  'n'
  'na'
  'nac'
  .....
  'Nachman Meuman'
  
  SELECT len('Nachman Meuman');


WITH tbl (num ,letter )
AS
(SELECT 1 , CAST(LEFT('Nachman Meuman',1) as varchar(20))
 UNION ALL
 SELECT num+1 ,CAST(LEFT('Nachman Meuman',num+1) AS VARCHAR(20))
 FROM tbl
 WHERE num < LEN('Nachman Meuman')
 )
 SELECT *
 FROM tbl;


 SELECT DATENAME(YY,GETDATE());

  SELECT DATENAME(MM,GETDATE());

   SELECT DATENAME(DW,GETDATE());

SELECT DATENAME(DW,-1);
SELECT DATENAME(DW,0);
SELECT DATENAME(DW,1);
SELECT DATENAME(DW,2);
SELECT DATENAME(DW,-1);
SELECT DATENAME(DW,6);

WITH wd (NUM,wd_column)
AS
(SELECT 1,DATENAME(DW,-1)
 UNION ALL
 SELECT NUM+1,DATENAME(DW,NUM-1)
 FROM WD
 WHERE num <7
 )
 select *
 from wd;


 USE NORTHWIND

 SELECT employeeid, lastname, ReportsTo
 FROM employees
 WHERE ReportsTo IS NULL


  SELECT employeeid, lastname, ReportsTo
 FROM employees
 WHERE ReportsTo=2;


  SELECT employeeid, lastname, ReportsTo
 FROM employees
 WHERE ReportsTo =5;


 WITH emp_hir (reportsto ,employeeid, lastname)
 AS
 ( SELECT reportsto ,employeeid, lastname
 FROM employees
 WHERE ReportsTo IS NULL
 UNION ALL
 SELECT C.reportsto ,C.employeeid, C.lastname
 FROM employees c JOIN emp_hir a
 ON c.ReportsTo = A.EMPLOYEEID
 )
 SELECT employeeid , lastname , reportsto
 FROM emp_hir;
