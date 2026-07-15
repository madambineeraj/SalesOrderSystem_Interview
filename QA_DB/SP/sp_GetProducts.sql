CREATE OR ALTER PROCEDURE sp_GetProducts
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ProductId,
        ProductName,
        UnitPrice
    FROM Products
    WHERE IsActive = 1
    ORDER BY ProductName;
END
GO