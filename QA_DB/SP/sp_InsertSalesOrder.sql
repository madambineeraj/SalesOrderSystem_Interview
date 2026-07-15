CREATE OR ALTER PROCEDURE sp_InsertSalesOrder
(
    @VendorName NVARCHAR(150),
    @VendorCode NVARCHAR(50),
    @OrderNumber NVARCHAR(30),
    @OrderDate DATE,
    @CustomerId INT,
    @GrandTotal DECIMAL(18,2),
    @Remarks NVARCHAR(500),
    @CreatedBy INT
)
AS
BEGIN

SET NOCOUNT ON;

INSERT INTO SalesOrders
(
    VendorName,
    VendorCode,
    OrderNumber,
    OrderDate,
    CustomerId,
    GrandTotal,
    Remarks,
    CreatedBy
)
VALUES
(
    @VendorName,
    @VendorCode,
    @OrderNumber,
    @OrderDate,
    @CustomerId,
    @GrandTotal,
    @Remarks,
    @CreatedBy
);

SELECT CAST(SCOPE_IDENTITY() AS INT);

END
GO