CREATE OR ALTER PROCEDURE sp_DeleteSalesOrderItems
(
    @SalesOrderId INT
)
AS
BEGIN

DELETE FROM SalesOrderItems

WHERE SalesOrderId=@SalesOrderId;

END
GO