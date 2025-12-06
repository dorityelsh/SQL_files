---Chapter 15 T- SQL

-------------------------------------------------------------------------

-- T-SQL - Variables, Conditions and Loops

-----------DECLARE EXAMPLE---------------------------------------------

DECLARE
	 @first_var NUMERIC(3)
	 , @sec_var VARCHAR(20)

-----------INITIALIZE EXAMPLE------------------------------------------

DECLARE @first_var NUMERIC(3), @sec_var VARCHAR(20)

SET @first_var = 43
SET @sec_var = 'such a nice number'

-----------VARIABLE PRINT----------------------------------------------

DECLARE 
	@first_var NUMERIC(3)
	, @sec_var VARCHAR(20)

SET @first_var = 43
SET @sec_var = 'such a nice number'

PRINT @first_var
PRINT CAST(@first_var AS VARCHAR(20)) +' IS '+ @sec_var --ONLY CHARACTERS
PRINT 8

SELECT @first_var, @sec_var

-----------INTERACTION T-SQL AND SQL STATMENT--------------------------

DECLARE @prod_id NUMERIC(4)
	, @prod_name VARCHAR(30)
	, @price MONEY

SET @prod_id = 1

SELECT @prod_name = productname, @price = unitprice
FROM products
WHERE productid = @prod_id

PRINT 'Detailes for product number '+CAST(@prod_id AS VARCHAR)+' are: '+@prod_name+' '+CAST(@price AS VARCHAR)


SELECT @prod_name, @price

SET @prod_id = 18

SELECT @prod_name = productname, @price = unitprice
FROM products
--WHERE productid = @prod_id

PRINT 'Detailes for product number '+CAST(@prod_id AS VARCHAR)+' are: '+@prod_name+' '+CAST(@price AS VARCHAR)


SELECT @prod_name, @price


select * from Products

