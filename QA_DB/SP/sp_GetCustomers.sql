CREATE OR ALTER PROCEDURE sp_GetCustomers
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CustomerId,
        CustomerName
    FROM Customers
    WHERE IsActive = 1
    ORDER BY CustomerName;
END
GO