CREATE OR ALTER PROCEDURE sp_InsertSalesOrderItem
(
    @SalesOrderId INT,
    @ProductId INT,
    @ItemCode NVARCHAR(50),
    @ItemName NVARCHAR(150),
    @UOM NVARCHAR(30),
    @Quantity DECIMAL(18,2),
    @Amount DECIMAL(18,2),
    @Total DECIMAL(18,2)
)
AS
BEGIN

SET NOCOUNT ON;

INSERT INTO SalesOrderItems
(
    SalesOrderId,
    ProductId,
    ItemCode,
    ItemName,
    UOM,
    Quantity,
    Amount,
    Total
)
VALUES
(
    @SalesOrderId,
    @ProductId,
    @ItemCode,
    @ItemName,
    @UOM,
    @Quantity,
    @Amount,
    @Total
);

END
GO