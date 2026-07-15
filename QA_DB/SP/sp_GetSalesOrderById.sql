CREATE OR ALTER PROCEDURE sp_GetSalesOrderById
(
    @SalesOrderId INT
)
AS
BEGIN
    SET NOCOUNT ON;

    -- Header
SELECT

SalesOrderId,

VendorName,

VendorCode,

OrderNumber,

OrderDate,

CustomerId,

GrandTotal,

Remarks

FROM SalesOrders

WHERE SalesOrderId=@SalesOrderId

    -- Items
    SELECT
        SOI.SalesOrderItemId,
        SOI.SalesOrderId,
        SOI.ProductId,
        P.ProductName,
        SOI.Quantity,
        SOI.UnitPrice,
        SOI.LineTotal
    FROM SalesOrderItems SOI
    INNER JOIN Products P
        ON SOI.ProductId = P.ProductId
    WHERE SOI.SalesOrderId = @SalesOrderId;
END
GO