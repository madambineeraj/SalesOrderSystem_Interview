CREATE OR ALTER PROCEDURE sp_UpdateSalesOrder
(
    @SalesOrderId INT,
    @VendorName NVARCHAR(150),
    @VendorCode NVARCHAR(50),
    @OrderDate DATE,
    @CustomerId INT,
    @GrandTotal DECIMAL(18,2),
    @Remarks NVARCHAR(500)
)
AS
BEGIN

UPDATE SalesOrders
SET

VendorName=@VendorName,

VendorCode=@VendorCode,

OrderDate=@OrderDate,

CustomerId=@CustomerId,

GrandTotal=@GrandTotal,

Remarks=@Remarks,

UpdatedDate=GETDATE()

WHERE SalesOrderId=@SalesOrderId;

END
GO