---Chapter 13 -- DDL -- Data Definition Language

---CREATE , ALTER , DROP

USE MASTER

CREATE DATABASE TestDB

DROP DATABASE TestDB


CREATE DATABASE TestDB
----create table

USE testdb

SELECT USER

CREATE TABLE tbl1
(id INT
)

SP_HELP tbl1  -- alt + f1

insert into tbl1
values (1),
		(1),
		(2),
		('a')

select * from tbl1

insert into tbl1
values (1),
		(1),
		(2)

ALTER TABLE tbl1
ADD name VARCHAR


select * from tbl1

insert into tbl1
values (1,'A'),
		(1,'B'),
		(2,'V')


---String or binary data would be truncated in table 'TestDB.dbo.tbl1'
insert into tbl1
values (10,'AVI')


SELECT * FROM tbl1


DROP TABLE tbl1


--IDENTITY

CREATE TABLE tbl1
(id INT IDENTITY,
 NAME VARCHAR (20)
 )
 
SELECT * FROM tbl1

--An explicit value for the identity column in table 'tbl1' can only be specified when a column list is used and IDENTITY_INSERT is ON.

INSERT INTO tbl1
VALUES (1 ,'Avi')


INSERT INTO tbl1
VALUES ('Avi')


INSERT INTO tbl1
VALUES ('Moshe')


INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')


SELECT * FROM tbl1


DELETE FROM tbl1
WHERE id IN (2,3)


INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')

--String or binary data would be truncated in table 'TestDB.dbo.tbl1', column 'NAME'. Truncated value: 'ShimonDFJKSFJSDJAFJD'.
INSERT INTO tbl1
VALUES ('ShimonDFJKSFJSDJAFJDUIFUUF')



SELECT * FROM tbl1

INSERT INTO tbl1
VALUES ('Aviva')


DROP TABLE TBL1

CREATE TABLE tbl1
(id INT IDENTITY(100,10),
 NAME VARCHAR (20)
 )
 

 INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')



SELECT * FROM tbl1


SELECT @@IDENTITY


 INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')

SELECT @@IDENTITY


SELECT * FROM tbl1

SELECT @@IDENTITY



SELECT IDENT_CURRENT('TBL1')


SELECT * FROM tbl1

BEGIN TRAN 

DELETE FROM tbl1

SELECT * FROM tbl1

 INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')

rollback


SELECT * FROM tbl1



SELECT IDENT_CURRENT('TBL1')

INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')


BEGIN TRAN 

TRUNCATE TABLE  tbl1

SELECT * FROM tbl1

 INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')

rollback

 INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')


DROP TABLE tbl1


---------------------------------CONSTRAINTS
---PRIMARY KEY -- PK
--FOREIGN KEY -- FK
--NOT NULL -- NN --*
--UNIQUE -- UK---#
--CHECK --- CK


----PRIMARY KEY

CREATE TABLE tbl1
(id int IDENTITY PRIMARY KEY,
 name VARCHAR(10)
 )

 INSERT INTO tbl1
VALUES ('Shimon'),
	    ('Yafit'),
		('Noa')
SELECT * FROM TBL1

DROP TABLE tbl1


CREATE TABLE tbl1
(id int  PRIMARY KEY,
 name VARCHAR(10)
 )


  INSERT INTO tbl1
VALUES (1,'Shimon')

--Violation of PRIMARY KEY constraint 'PK__tbl1__3213E83FDA909D52'
 INSERT INTO tbl1
VALUES (1,'Eyal')



DROP TABLE tbl1


CREATE TABLE tbl1
(id int CONSTRAINT tbl1_id_pk  PRIMARY KEY,
 name VARCHAR(10)
 )


 
  INSERT INTO tbl1
VALUES (1,'Shimon')

--Violation of PRIMARY KEY constraint 'tbl1_id_pk'
 INSERT INTO tbl1
VALUES (1,'Eyal')

--Cannot insert the value NULL into column 'id'
 INSERT INTO tbl1
VALUES (null,'Eyal')

--Cannot insert the value NULL into column 'id',
 INSERT INTO tbl1 (name)
VALUES ('Eyal')


------------NOT NULL 


DROP TABLE tbl1


CREATE TABLE tbl1
(id int CONSTRAINT tbl1_id_pk  PRIMARY KEY,
 name VARCHAR(10) NOT NULL
 )

--Cannot insert the value NULL into column 'name'
  INSERT INTO tbl1 (ID)
VALUES (1)


  INSERT INTO tbl1 (ID,name)
VALUES (1,'Moran')

SELECT * FROM tbl1

---Cannot insert the value NULL into column 'name'
INSERT INTO tbl1 
VALUES (2,null)

--(1 row affected)

INSERT INTO tbl1 
VALUES (2,'')

----UNIQUE

DROP TABLE tbl1


CREATE TABLE tbl1
(id int CONSTRAINT tbl1_id_pk  PRIMARY KEY,
 name VARCHAR(10) NOT NULL,
 Email VARCHAR(50) CONSTRAINT tbl1_email_uk UNIQUE

 )


   INSERT INTO tbl1 (ID,name,Email)
VALUES (1,'Moran','moran@gmail.com')


---Violation of UNIQUE KEY constraint 'tbl1_email_uk'
   INSERT INTO tbl1 (ID,name,Email)
VALUES (2,'Moran','moran@gmail.com')


   INSERT INTO tbl1 (ID,name,Email)
VALUES (2,'Moran','moran1@gmail.com')


   INSERT INTO tbl1 (ID,name,Email)
VALUES (3,'Moran','morangmail.com')


select * from tbl1


   INSERT INTO tbl1 (ID,name,Email)
VALUES (4,'Menashe',null)

---Violation of UNIQUE KEY constraint 'tbl1_email_uk'
INSERT INTO tbl1 (ID,name,Email)
VALUES (5,'Yael',null)



----CHECK

DROP TABLE tbl1


CREATE TABLE tbl1
(id int CONSTRAINT tbl1_id_pk  PRIMARY KEY,
 name VARCHAR(10) NOT NULL,
 Email VARCHAR(50) CONSTRAINT tbl1_email_ck CHECK (email LIKE '%@%.%'),
 Salary MONEY CONSTRAINT tbl1_sal_ck CHECK (salary >=10000)

 )

 INSERT INTO tbl1
 VALUES (1,'Yossi','yossi@gmail.com',15000)

  INSERT INTO tbl1
 VALUES (2,'Yossi','yossi@gmail.com',15000)


  INSERT INTO tbl1
 VALUES (3,'Yossi',null,15000)


   INSERT INTO tbl1
 VALUES (4,'Yossi',null,15000)

 select * from tbl1

 ---The INSERT statement conflicted with the CHECK constraint "tbl1_email_ck"
   INSERT INTO tbl1
 VALUES (5,'Yossi','yossigmail.com',15000)


    INSERT INTO tbl1
 VALUES (5,'Yossi','@yossigmail.com',15000)

 --The INSERT statement conflicted with the CHECK constraint "tbl1_sal_ck"
     INSERT INTO tbl1
 VALUES (6,'Yossi','@yossigmail.com',9999.99)

 INSERT INTO tbl1
 VALUES (6,'Yossi','@yossigmail.com',ceiling(9999.99))


 ----FOREIGN KEY

 DROP TABLE TBL1


 ---Parent table
 CREATE TABLE dep
 (DepID INT CONSTRAINT dep_id_pk PRIMARY KEY,
  DepName VARCHAR(20) NOT NULL
  )

--Chaild table
  CREATE TABLE emp
  (EmpID INT IDENTITY(1,1) CONSTRAINT emp_id_pk PRIMARY KEY,
   Lname VARCHAR(25) NOT NULL,
   DepIDfk INT CONSTRAint emp_depid_fk FOREIGN KEY REFERENCES dep(depid)
   )

insert into dep
values (10,'BI'),
		(20,'SALES'),
		(30,'IT')


INSERT INTO emp
VALUES ('Moshe',10),
		('Mor',10),
		('Zafi',null),
		('Shifra',30)


SELECT * FROM DEP
SELECT * FROM EMP

--The INSERT statement conflicted with the FOREIGN KEY constraint "emp_depid_fk".
INSERT INTO emp
VALUES ('Moshe',100)

--The DELETE statement conflicted with the REFERENCE constraint "emp_depid_fk"
DELETE FROM DEP
WHERE depid = 10

--(1 row affected)

DELETE FROM DEP
WHERE depid = 20

--The UPDATE statement conflicted with the REFERENCE constraint "emp_depid_fk".
UPDATE DEP
SET depid = 100
WHERE depid = 10


delete from emp
where DepIDfk = 10

SELECT * FROM DEP
SELECT * FROM EMP


UPDATE DEP
SET depid = 100
WHERE depid = 10

----Could not drop object 'dep' because it is referenced by a FOREIGN KEY constraint.

DROP TABLE dep


DROP TABLE emp


DROP TABLE dep



---Complex constraints


CREATE TABLE Dep
(DepID INT CONSTRAINT dep_id_pk PRIMARY KEY, ---COLUMN LEVEL
 DepName VARCHAR(25) NOT NULL
 )


 ---CONSTRAINT TABLE LEVEL
 CREATE TABLE Emp
 (Empid INT IDENTITY,
  Lname VARCHAR(25) NOT NULL ,
  BirthDate DATE,
  HDate DATETIME DEFAULT GETDATE(),
  Salary MONEY,
  Email VARCHAR(50),
  DepID INT,
  CONSTRAINT emp_id_pk PRIMARY KEY(empid),
  CONSTRAINT emp_hdate_ck CHECK(hdate >=GETDATE()
								AND DATEDIFF(YY,birthdate,getdate())>=18),
  CON[dbo].[Shippers]STRAINT emp_Lname_ck CHECK(LEN(LNAME)>=2),
  CONSTRAINT emp_sal_ck   CHECK(salary BETWEEN 6000 AND 100000 ),
  CONSTRAINT emp_email_uk UNIQUE (email),
  CONSTRAINT emp_email_ck CHECK (email LIKE '%@%.%'),
  CONSTRAINT emp_depid_fk FOREIGN KEY(depid) REFERENCES dep(depid)
  )

  INSERT INTO emp (lname, salary)
  VALUES ('Itay',ROUND(54544.5656,2))

    INSERT INTO emp (lname, salary,EMAIL)
  VALUES ('Itay',54544.5656,'itay@gmail.com')


  SELECT * FROM EMP
  sp_help emp



  ---Complex primary key


  CREATE TABLE Video
  (v_id INT,
   v_copy INT,
   v_name VARCHAR(10),
   CONSTRAINT video_id_copy_pk PRIMARY KEY (v_id,v_copy)
   )

   INSERT INTO Video
   VALUES (1,1,'A'),
		   (1,2,'A'),
		   (1,3,'A'),
		   (2,1,'B'),
		   (2,2,'B'),
		   (2,3,'B')


	SELECT * FROM Video

--Violation of PRIMARY KEY constraint 'video_id_copy_pk
	INSERT INTO Video
   VALUES (1,1,'C')


   CREATE TABLE courses
   (Course_id INT,
	Course_Date DATE,
	Student_id VARCHAR(10),
	--Grade number(8,1)
	Grade FLOAT CONSTRAINT course_grade_ck CHECK(grade BETWEEN 0 AND 100),
	CONSTRAINT course_id_date_stud_pk PRIMARY KEY(Course_id,Course_DATE,Student_id)
	)


	insert into courses
	values (9297,'2022-02-23','021554',null),
			(9297,'2022-02-23','064575',null),
			(9297,'2022-02-23','8768465',null),
			(9297,'2021-02-23','021554',null)

---Violation of PRIMARY KEY constraint 'course_id_date_stud_pk'
	INSERT INTO courses
	VALUES (9297,'2022-02-23','021554',null)



----ALTER TABLE
---ADD|ALTER|DROP



ALTER TABLE emp
ADD Phone VARCHAR(10)
	,Country VARCHAR(50)

ALTER TABLE emp
DROP COLUMN country


select * from emp

UPDATE emp
SET phone = '052645454'

---String or binary data would be truncated in table 'TestDB.dbo.Emp'
UPDATE emp
SET phone = '05264545465546546'


ALTER TABLE emp
ALTER COLUMN phone VARCHAR(20)

UPDATE emp
SET phone = '05264545465546546'
WHERE empid = 3


select * from emp

---String or binary data would be truncated in table 'TestDB.dbo.Emp', column 'Phone'. Truncated value: ''.
ALTER TABLE emp
ALTER COLUMN phone VARCHAR(10)


UPDATE emp
SET phone = LEFT ('05264545465546546',10)
WHERE empid = 3


ALTER TABLE emp
ALTER COLUMN phone VARCHAR(10)


ALTER TABLE emp
ADD CONSTRAINT emp_phone_uk UNIQUE(Phone)

sp_help emp

--Violation of UNIQUE KEY constraint 'emp_phone_uk'.
UPDATE emp
SET phone = '052645454'


ALTER TABLE emp
DROP  CONSTRAINT emp_phone_uk 


UPDATE emp
SET phone = '052645454'


select * from emp


---The CREATE UNIQUE INDEX statement terminated because a duplicate key was found for the object name 'dbo.Emp' 
ALTER TABLE emp
ADD CONSTRAINT emp_phone_uk UNIQUE(Phone)



---COPY TABLE

SELECT *
INTO new_tbl
FROM emp


select * from new_tbl


SELECT empid , lname , Salary
INTO new_tbl1
FROM emp


SELECT *
INTO new_products
FROM Northwind.dbo.Products


select * from new_products

ALTER TABLE new_products
ADD CONSTRAINT new_pro_pk PRIMARY KEY(productid)


SELECT ProductID , ProductName , categoryid, UnitPrice, unitprice *1.17 AS Total
INTO new_products1
FROM Northwind.dbo.Products
WHERE categoryid = 1


SELECT * FROM new_products1


SELECT ProductID , ProductName , categoryid, UnitPrice, CAST (unitprice *1.17 AS FLOAT) AS Total
INTO new_products2
FROM Northwind.dbo.Products
WHERE categoryid = 1


SELECT * FROM new_products2


SELECT ProductID , ProductName , categoryid, UnitPrice, unitprice *1.17 AS Total
INTO new_products3
FROM Northwind.dbo.Products
WHERE 1=2



SELECT * FROM new_products3

---create temporary table


create table #temp1
(id int,
 name varchar)