
WITH HW (ID,letter)as(SELECT 1, CAST(LEFT('HELLO WORLD',1) AS varchar (15))UNION ALLSELECT ID+1, CAST(SUBSTRING('HELLO WORLD',ID+1,1) AS varchar (15))FROM HWWHERE ID<LEN ('HELLO WORLD'))SELECT letterFROM HW
WHERE letter <> ' '


SELECT substring('HELLO WORLD',1,1) 
SELECT substring('HELLO WORLD',2,1) 

 WITH emp_hir (reportsto ,employeeid, lastname ,TreeLevel)
 AS
 ( SELECT reportsto ,employeeid, lastname,1
 FROM employees
 WHERE ReportsTo IS NULL
 UNION ALL
 SELECT C.reportsto ,C.employeeid, C.lastname,TreeLevel+1
 FROM employees c JOIN emp_hir a
 ON c.ReportsTo = A.EMPLOYEEID
 )
 SELECT employeeid , lastname ,TreeLevel
 FROM emp_hir;

 WITH emp_hir (reportsto ,employeeid, lastname ,TreeLevel)
 AS
 ( SELECT reportsto ,employeeid, lastname,1
 FROM employees
 WHERE ReportsTo IS NULL
 UNION ALL
 SELECT C.reportsto ,C.employeeid, C.lastname,TreeLevel+1
 FROM employees c JOIN emp_hir a
 ON c.ReportsTo = A.EMPLOYEEID
 )
 SELECT CONCAT(replicate('-',treelevel *3),' ',employeeid ,' ', lastname) --, reportsto,TreeLevel
 FROM emp_hir;





 SELECT REPLICATE('*',10)

  SELECT REPLICATE('Hello',2)

   SELECT REPLICATE('-',3)