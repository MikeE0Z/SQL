---PROYECTO
---Inteligencia de Negocios 7

---ACTIVIDAD1: Liste el total facturado por categoria.
SELECT c.categoryName as Categoria, SUM (d.quantity*d.unitprice)as TOTAL_FACTURADO
From Categories c
JOIN Products p on c.categoryId=p.categoryId
JOIN "order details" d on p.productid=d.productid
Group by c.categoryName

---ACTIVIDAD 2: Comparacion entre los años facturados por categoria
SELECT YEAR (o.OrderDate) as Año, c.CategoryName as Categoria,
	   sum (d.UnitPrice*d.Quantity) as [Total facturado]
From Categories c
JOIN Products p ON c.CategoryID=p.CategoryID
JOIN [Order Details] d ON d.ProductID=p.ProductID
JOIN Orders o ON o.OrderID =d.OrderID
Group by year(o.OrderDate), c.CategoryName
order by 2

---ACTIVIDAD 3: Realice el listado Por CATEGORIA|AÑO 1996|1997|1998
  
SELECT Categoria,[1996] AS Año_1996, [1997] AS Año_1997, [1998] AS Año_1998
FROM 
(SELECT c.CategoryName as Categoria,year (O.OrderDate)[YEAR],
	(D.UnitPrice*D.Quantity)as [Total_Facturado]
	FROM Categories C
		INNER JOIN Products P ON C.CategoryID=P.CategoryID
		INNER JOIN [Order Details] D ON P.ProductID=D.ProductID
		INNER JOIN Orders O ON O.OrderID=D.OrderID
)
PIV
PIVOT (sum(Total_Facturado)
FOR[YEAR]IN([1996],[1997],[1998]))GAHP
            
---ACTIVIDAD 4: Agregue el total facturado por categoria junto con el detalle comparativo por año 
---CATEGORIA|1966|1997|1998|TOTAL
SELECT Categoria,[1996] AS Año_1996, [1997] AS Año_1997, [1998] AS Año_1998,
	   GAHP.[1996] +GAHP.[1997] +GAHP.[1998] as Total_Facturado
FROM 
(SELECT c.CategoryName as Categoria,year(o.OrderDate)[year],
		(D.UnitPrice*D.Quantity)as Total
		FROM Categories C
		INNER JOIN Products P on C.CategoryID=P.CategoryID
		INNER JOIN [Order Details] D ON P.ProductID=D.ProductID
		INNER JOIN Orders o ON o.OrderID=D.OrderID
)
PIV
PIVOT 
(sum(Total)FOR[year]IN([1996],[1997],[1998]))GAHP
    
    
---ACTIVIDAD 5: Analisis detallado de la categoria Beverages
SELECT c.CategoryName as Categoria,
       YEAR(o.orderdate)as Año,
       p.productname as Producto,
       Sum(d.quantity*d.unitprice) as Monto
From Categories c
	JOIN Products p on c.categoryId=p.categoryId
	JOIN "Order Details" d on p.ProductID=d.ProductID
	JOIN Orders o on o.OrderID=d.OrderID
where c.CategoryID=1
Group by c.CategoryName,YEAR(o.OrderDate),p.ProductName 
order by 1,3,2