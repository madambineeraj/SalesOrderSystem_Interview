CREATE OR ALTER PROCEDURE sp_GetSalesOrders
AS
BEGIN
    SET NOCOUNT ON;

    SELECT

SO.SalesOrderId,

SO.OrderNumber,

SO.OrderDate,

SO.VendorName,

SO.VendorCode,

SO.CustomerId,

C.CustomerName,

SO.GrandTotal,

SO.Remarks

FROM SalesOrders SO

INNER JOIN Customers C

ON SO.CustomerId=C.CustomerId

ORDER BY SO.SalesOrderId DESC
END
GO