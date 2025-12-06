---Chapter 15 -- Error Handling

---The DELETE statement conflicted with the REFERENCE constraint "FK_Products_Categories". The conflict occurred in database "Northwind", table "dbo.Products", column 'CategoryID'.

DELETE FROM categories
WHERE CategoryID =1

DELETE FROM categories
WHERE CategoryID =10


GO
---System Errorr
DECLARE
	@catid INT =1


	PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid

	PRINT 2


GO

SELECT *
FROM sys.messages

SELECT count(distinct message_id)
FROM sys.messages

SELECT *
FROM sys.messages
WHERE message_id = 547

---User Error 
--(0 rows affected)

GO
DECLARE
	@catid INT =10


	PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid

	PRINT 2



	-----TRY & CATCH


GO
---System Errorr
DECLARE
	@catid INT =1

BEGIN TRY
	PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid

	PRINT 2
END TRY
BEGIN CATCH
	PRINT 3
	PRINT 'Error in catch'
END CATCH



GO
---System Errorr
DECLARE
	@catid INT =10

BEGIN TRY
	PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid

	PRINT 2
END TRY
BEGIN CATCH
	PRINT 3
	PRINT 'Error in catch'
END CATCH


go

BEGIN TRY
	DELETE FROM categories
	WHERE CategoryID =1
END TRY
BEGIN CATCH
	PRINT 'Error in catch'
END CATCH



BEGIN TRY
	DELETE FROM categories
	WHERE CategoryID =10
END TRY
BEGIN CATCH
	PRINT 'Error in catch'
END CATCH


go

BEGIN TRY
	DELETE FROM categories
	WHERE CategoryID =1
END TRY
BEGIN CATCH
	PRINT 'Error in catch'
	PRINT ERROR_NUMBER()
	PRINT ERROR_MESSAGE()
	PRINT ERROR_SEVERITY()
	SELECT * FROM Categories
END CATCH



BEGIN TRY
	DELETE FROM categories
	WHERE CategoryID =10
END TRY
BEGIN CATCH
	PRINT 'Error in catch'
	PRINT ERROR_NUMBER()
	PRINT ERROR_MESSAGE()
	PRINT ERROR_SEVERITY()
	SELECT * FROM Categories
END CATCH


go

BEGIN TRY
	PRINT 1

	SELECT * FROM Categories

	DELETE FROM categories
	WHERE CategoryID =1

	PRINT 2
	--SELECT * FROM Categories
END TRY
BEGIN CATCH
	PRINT 3
	PRINT 'Error in catch'
	PRINT ERROR_NUMBER()
	PRINT ERROR_MESSAGE()
	PRINT ERROR_SEVERITY()
	PRINT 4
	--SELECT * FROM Categories
END CATCH



go
DECLARE
	@catid INT = 10
	,@raise MONEY = 1.1
BEGIN TRY
	PRINT 1
	
	DELETE FROM categories
	WHERE CategoryID =@catid

	PRINT 2
	
END TRY
BEGIN CATCH
	PRINT '------------------------------'
	PRINT 'Error in catch'
	PRINT ERROR_NUMBER()
	PRINT ERROR_MESSAGE()
	PRINT ERROR_SEVERITY()
	PRINT '-----------------------------'
	


	SELECT * FROM new_products
	WHERE CategoryID =@catid


	UPDATE new_products
	SET UnitPrice = unitprice *@raise
END CATCH



go
DECLARE
	@catid INT = 1
	,@raise MONEY = 1.1
BEGIN TRY
	PRINT 1
	
	SELECT * FROM new_products
	WHERE CategoryID =@catid


	UPDATE new_products
	SET UnitPrice = unitprice *@raise
	
	DELETE FROM categories
	WHERE CategoryID =@catid

	--SELECT * FROM new_products
	--WHERE CategoryID =@catid


	--UPDATE new_products
	--SET UnitPrice = unitprice *@raise

	PRINT 2
	
END TRY
BEGIN CATCH
	PRINT '------------------------------'
	PRINT 'Error in catch'
	PRINT ERROR_NUMBER()
	PRINT ERROR_MESSAGE()
	PRINT ERROR_SEVERITY()
	PRINT '-----------------------------'
	
END CATCH




GO

SELECT * FROM new_products

DECLARE
	@proid INT =1
	,@productname VARCHAR(40)
	,@Price MONEY
	,@raise MONEY

	SELECT @productname=ProductName , @Price= UnitPrice
	FROM new_products
	WHERE ProductID= @proid

	IF @price <=20
		BEGIN 
			set @raise = 1.2
		END
	ELSE
		BEGIN 
			set @raise = 1.1
		END

	BEGIN TRAN
		UPDATE new_products
		SET unitprice =UnitPrice*@raise
		WHERE ProductID= @proid

		UPDATE new_products
		SET ProductName = null
		WHERE ProductID= @proid

	COMMIT

	PRINT '--------------------Commit---------------------'

GO
SELECT * FROM new_products

go	
DECLARE
	@proid INT =1
	,@productname VARCHAR(40)
	,@Price MONEY
	,@raise MONEY

	SELECT @productname=ProductName , @Price= UnitPrice
	FROM new_products
	WHERE ProductID= @proid

	IF @price <=20
		BEGIN 
			set @raise = 1.2
		END
	ELSE
		BEGIN 
			set @raise = 1.1
		END
BEGIN TRY
	BEGIN TRAN
		UPDATE new_products
		SET unitprice =UnitPrice*@raise
		WHERE ProductID= @proid

		UPDATE new_products
		SET ProductName = null
		WHERE ProductID= @proid

	COMMIT

	PRINT '--------------------Commit---------------------'
END TRY
BEGIN CATCH
	PRINT '--------------------ERROR---------------------'
END CATCH


GO
ROLLBACK
GO



go	
DECLARE
	@proid INT =1
	,@productname VARCHAR(40)
	,@Price MONEY
	,@raise MONEY

	SELECT @productname=ProductName , @Price= UnitPrice
	FROM new_products
	WHERE ProductID= @proid

	IF @price <=20
		BEGIN 
			set @raise = 1.2
		END
	ELSE
		BEGIN 
			set @raise = 1.1
		END
BEGIN TRY
	BEGIN TRAN
		UPDATE new_products
		SET ProductName = null
		WHERE ProductID= @proid

		UPDATE new_products
		SET unitprice =UnitPrice*@raise
		WHERE ProductID= @proid


	COMMIT

	PRINT '--------------------Commit---------------------'
END TRY
BEGIN CATCH
	PRINT '--------------------ERROR---------------------'
END CATCH


GO
ROLLBACK


go	
DECLARE
	@proid INT =1
	,@productname VARCHAR(40)
	,@Price MONEY
	,@raise MONEY

	SELECT @productname=ProductName , @Price= UnitPrice
	FROM new_products
	WHERE ProductID= @proid

	IF @price <=20
		BEGIN 
			set @raise = 1.2
		END
	ELSE
		BEGIN 
			set @raise = 1.1
		END
BEGIN TRY
	BEGIN TRAN
		UPDATE new_products
		SET unitprice =UnitPrice*@raise
		WHERE ProductID= @proid

		UPDATE new_products
		SET ProductName = null
		WHERE ProductID= @proid

	COMMIT

	PRINT '--------------------Commit---------------------'
END TRY
BEGIN CATCH
	ROLLBACK
	PRINT '--------------------ROLLBACK---------------------'
END CATCH
GO


ROLLBACK

SELECT * FROM new_products



go	
DECLARE
	@proid INT =1
	,@productname VARCHAR(40)
	,@Price MONEY
	,@raise MONEY

	SELECT @productname=ProductName , @Price= UnitPrice
	FROM new_products
	WHERE ProductID= @proid

	IF @price <=20
		BEGIN 
			set @raise = 1.2
		END
	ELSE
		BEGIN 
			set @raise = 1.1
		END
BEGIN TRY
	BEGIN TRAN
		UPDATE new_products
		SET unitprice =UnitPrice*@raise
		WHERE ProductID= @proid

		SELECT * FROM new_products

		UPDATE new_products
		SET ProductName = null
		WHERE ProductID= @proid

	COMMIT

	PRINT '--------------------Commit---------------------'
END TRY
BEGIN CATCH
	ROLLBACK
	PRINT '--------------------ROLLBACK---------------------'
	SELECT ERROR_NUMBER(), ERROR_SEVERITY() , ERROR_LINE(), ERROR_MESSAGE()
END CATCH
GO

---USER ERRORS


DECLARE
	@catid INT =10


	PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid

	SELECT @@ROWCOUNT
	PRINT 2

	
GO
		UPDATE new_products
		SET unitprice =100
		WHERE UnitPrice<=20

		SELECT @@ROWCOUNT

GO

DECLARE
	@catid INT =10,
	@row_effect INT


	PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid

	set @row_effect= @@ROWCOUNT
	

	select @row_effect


GO

DECLARE
	@catid INT =10,
	@row_effect INT


	PRINT 1
	
	RAISERROR('This is my error 1',10,1)
	
	DELETE FROM categories
	WHERE CategoryID =@catid

	set @row_effect= @@ROWCOUNT

	
	IF  @row_effect= 0
		RAISERROR('This is my error 2',16,2)

	print '--------------22222------------'



	---USER ERROR & TRY..CATCH

GO

DECLARE
	@catid INT =10,
	@row_effect INT



BEGIN TRY
	RAISERROR('This is my error 1',10,1)
		PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid
	

	set @row_effect= @@ROWCOUNT

	
	IF  @row_effect= 0
		RAISERROR('This is my error 2',10,2)

	print '--------------TRY------------'
END TRY
BEGIN CATCH
	print '--------------CATCH------------'
	SELECT ERROR_NUMBER(), ERROR_SEVERITY() , ERROR_LINE(), ERROR_STATE(),ERROR_MESSAGE()
END CATCH





GO

DECLARE
	@catid INT =10,
	@row_effect INT
BEGIN TRY
	RAISERROR('This is my error 1',16,1)
		PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid
	

	set @row_effect= @@ROWCOUNT

	
	IF  @row_effect= 0
		RAISERROR('This is my error 2',10,2)

	print '--------------TRY------------'
END TRY
BEGIN CATCH
	print '--------------CATCH------------'
	SELECT ERROR_NUMBER(), ERROR_SEVERITY() , ERROR_LINE(), ERROR_STATE(),ERROR_MESSAGE()
END CATCH




go

CREATE TABLE log
(ErrID INT IDENTITY,
 ErrDate DATETIME DEFAULT GETDATE(),
 ErrUser VARCHAR(30),
 ErrNum INT,
 ErrMssg VARCHAR(500),
 ErrSev INT,
 ErrSate INT
 )


GO

DECLARE
	@catid INT =10,
	@row_effect INT
BEGIN TRY
	RAISERROR('This is my error 1',9,1)
		PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid
	
	set @row_effect= @@ROWCOUNT
	
	IF  @row_effect= 0
		RAISERROR('This is my error 2',10,2)

	print '--------------TRY------------'
END TRY
BEGIN CATCH
	print '--------------CATCH------------'
	INSERT INTO log
	VALUES (Default,USER,ERROR_NUMBER(),ERROR_MESSAGE(),ERROR_SEVERITY() ,ERROR_STATE())
	
END CATCH



SELECT * FROM LOG


GO

DECLARE
	@catid INT =1,
	@row_effect INT
BEGIN TRY
	BEGIN TRAN
	RAISERROR('This is my error 1',9,1)
		PRINT 1

	DELETE FROM categories
	WHERE CategoryID =@catid
	
	set @row_effect= @@ROWCOUNT
	
	IF  @row_effect= 0
		RAISERROR('This is my error 2',16,2)

	print '--------------TRY------------'
	COMMIT
END TRY
BEGIN CATCH
	print '--------------CATCH------------'
	ROLLBACK
	INSERT INTO log
	VALUES (Default,USER,ERROR_NUMBER(),ERROR_MESSAGE(),ERROR_SEVERITY() ,ERROR_STATE())
	--ROLLBACK
	
END CATCH



SELECT * FROM LOG