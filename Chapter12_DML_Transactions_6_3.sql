sp_help emp--(ALT +F1)

CREATE TABLE my_employees (id INT PRIMARY KEY,name VARCHAR (50),title VARCHAR(50) ,deptid INT,salary MONEY DEFAULT 3500)

INSERT INTO my_employees (id,name,title)SELECT EmployeeID,FirstName+' - '+LastName,TitleFROM EmployeesWHERE EmployeeID>5

SELECT * FROM my_employees

UPDATE my_employees
SET name = replace (name, '-',' ')


INSERT INTO my_employees
VALUES (1,'Eitan','Manage',NULL, 7000)



INSERT INTO my_employees
VALUES (1,'Eitan','Manage',NULL, '8000 ù"ç')


INSERT INTO my_employees
VALUES (2,'Itay','Manager',NULL, 17000)


---Transactions



---(1 row affected)  ---AUTO commit

INSERT INTO my_employees
VALUES (3,'Itay','Manager',NULL, 17000)


---Cannot convert a char value to money. The char value has incorrect syntax.
---AUTO rollback

INSERT INTO my_employees
VALUES (4,'Eitan','Manage',NULL, '8000 ù"ç')



SELECT * FROM my_employees


--The ROLLBACK TRANSACTION request has no corresponding BEGIN TRANSACTION.

ROLLBACK


COMMIT

BEGIN TRAN 

UPDATE my_employees
SET salary = salary - 2000
WHERE id = 3


SELECT * FROM my_employees

UPDATE my_employees
SET salary = salary + 2000
WHERE id = 6

SELECT * FROM my_employees

commit

---The ROLLBACK TRANSACTION request has no corresponding BEGIN TRANSACTION.

ROLLBACK


BEGIN TRAN 

UPDATE my_employees
SET salary = salary - 2000
WHERE id = 3


SELECT * FROM my_employees

UPDATE my_employees
SET salary = salary + 2000


SELECT * FROM my_employees


DELETE FROM my_employees

ROLLBACK


UPDATE my_employees
SET salary = salary - 2000
WHERE id = 3

ROLLBACK


BEGIN TRAN


UPDATE my_employees
SET salary = salary - 2000


SELECT * FROM my_employees

rollback



BEGIN TRAN


UPDATE my_employees
SET salary = salary - 2000
WHERE id = 1

commit

