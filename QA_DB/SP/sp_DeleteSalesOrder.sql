CREATE OR ALTER PROCEDURE sp_DeleteSalesOrder
(
    @SalesOrderId INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM SalesOrders
    WHERE SalesOrderId = @SalesOrderId;
END
GO