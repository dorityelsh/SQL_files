---------------------------------------------------
-- Using LIKE to find strings containing % 
---------------------------------------------------
IF OBJECT_ID('dbo.like_test', 'U') IS NOT NULL  DROP TABLE dbo.like_test
GO

CREATE TABLE like_test
(id varchar(25))

INSERT INTO like_test VALUES ('Milk 9%')
INSERT INTO like_test VALUES ('Milk 10%')
INSERT INTO like_test VALUES ('Milk 28%')
INSERT INTO like_test VALUES ('Bamba')
INSERT INTO like_test VALUES ('Bisli')

INSERT INTO like_test VALUES ('Bis50%li')

INSERT INTO like_test VALUES ('%10Bisli')
SELECT * 
FROM like_test 
WHERE id like '%a'


SELECT * 
FROM like_test 
WHERE id like '%[afjcI]'


SELECT * 
FROM like_test 
WHERE id like '%[^I]'


SELECT * 
FROM like_test 
WHERE id like '%a'
OR id like '%I'
OR id like '%F'
OR id like '%J'
OR id like '%C'





SELECT * 
FROM like_test 
WHERE id like '%%'


SELECT * 
FROM like_test 
WHERE id like '%[%]'


-- NOT ANSI 
SELECT * 
FROM like_test 
WHERE id LIKE '%[%]%'

-- ANSI 
SELECT * 
FROM like_test 
WHERE id LIKE '%$%%' ESCAPE '$'
 


 SELECT * 
FROM like_test 
WHERE id LIKE '%\%' ESCAPE '\'---end with %



 SELECT * 
FROM like_test 
WHERE id LIKE '\%%' ESCAPE '\' --Start with %


 SELECT * 
FROM like_test 
WHERE id LIKE '%\%%' ESCAPE '\' --- contain %

 SELECT * 
FROM like_test 
WHERE id LIKE '%a'

 SELECT * 
FROM like_test 
WHERE id LIKE '%#%' ESCAPE '#'


 SELECT * 
FROM like_test 
WHERE id LIKE '%a%'

 SELECT * 
FROM like_test 
WHERE id LIKE '%%%'


 SELECT * 
FROM like_test 
WHERE id LIKE '%[%]%'


 SELECT * 
FROM like_test 
WHERE id LIKE '%\%%' escape '\'


 SELECT * 
FROM like_test 
WHERE id LIKE '%1%%' escape '1'