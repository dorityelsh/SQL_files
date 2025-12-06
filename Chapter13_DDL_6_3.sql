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