--1

SELECT 
    p.PersonID,
    p.FullName,
    COUNT(i.InvoiceID) AS TotalFacturas,
    CASE 
        WHEN COUNT(i.InvoiceID) > 0 THEN 'Ha vendido'
        ELSE 'No ha vendido'
    END AS EstadoVenta
FROM Application.People p
LEFT JOIN Sales.Invoices i
    ON i.SalespersonPersonID = p.PersonID
GROUP BY 
    p.PersonID,
    p.FullName
ORDER BY TotalFacturas DESC;


--2

SELECT 
    YEAR(i.InvoiceDate) AS Año,
    DATENAME(MONTH, i.InvoiceDate) AS Mes,
    MONTH(i.InvoiceDate) AS MesNumero,
    SUM(il.Quantity * il.UnitPrice) AS IngresosTotales
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY 
    YEAR(i.InvoiceDate),
    DATENAME(MONTH, i.InvoiceDate),
    MONTH(i.InvoiceDate)
ORDER BY 
    Año,
    MesNumero;


	--3

	SELECT 
    c.CustomerID,
    c.CustomerName,
    MAX(i.InvoiceDate) AS UltimaCompra,
    DATEDIFF(DAY, MAX(i.InvoiceDate), GETDATE()) AS DiasSinCompra,
    SUM(il.Quantity * il.UnitPrice) AS TotalConsumido
FROM Sales.Customers c
LEFT JOIN Sales.Invoices i
    ON i.CustomerID = c.CustomerID
LEFT JOIN Sales.InvoiceLines il
    ON il.InvoiceID = i.InvoiceID
GROUP BY 
    c.CustomerID,
    c.CustomerName
ORDER BY 
    DiasSinCompra DESC;


	

