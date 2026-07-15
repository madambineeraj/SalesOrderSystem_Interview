CREATE OR ALTER PROCEDURE sp_GetSalesOrderItems
(
    @SalesOrderId INT
)
AS
BEGIN

SET NOCOUNT ON;

SELECT

SalesOrderItemId,

ProductId,

ItemCode,

ItemName,

UOM,

Quantity,

Amount,

Total

FROM SalesOrderItems

WHERE SalesOrderId=@SalesOrderId;

END
GO