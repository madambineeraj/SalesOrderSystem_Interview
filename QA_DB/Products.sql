CREATE TABLE Products
(
    ProductId INT IDENTITY(1,1) PRIMARY KEY,

    ProductName NVARCHAR(150) NOT NULL,

    UnitPrice DECIMAL(18,2) NOT NULL,

    IsActive BIT DEFAULT(1)
);
GO