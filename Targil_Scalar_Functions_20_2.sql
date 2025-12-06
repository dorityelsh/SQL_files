SELECT P.ProductID, p.UnitPrice*0.12
	,CAST(p.UnitPrice*0.12 AS FLOAT) AS "FLOAT"
	,CAST(p.UnitPrice*0.12 AS INT) AS "INT"
	,CAST(p.UnitPrice*0.12 AS MONEY) AS "MONEY"
	,ROUND (p.UnitPrice*0.12, 0)
	,CAST(ROUND (p.UnitPrice*0.12, 0) AS INT) AS "number"
	,CAST(p.UnitPrice*0.12 AS NUMERIC(8,3)) AS "NUMERIC"
	--- how to delete the zero number?
FROM dbo.Products  P



SELECT o.OrderID, o.OrderDate
,DATEPART(MM,o.OrderDate) AS MM
,DATEPART(Q,o.OrderDate) AS q
,DATENAME(MM,o.OrderDate) AS Month_Name
,DATEDIFF(MM,O.OrderDate,GETDATE())/12 AS YY
,CAST(DATEDIFF(MM,O.OrderDate,GETDATE()) AS MONEY)/12 AS YY
FROM dbo.Orders  o
