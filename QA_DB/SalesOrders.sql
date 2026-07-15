CREATE TABLE SalesOrders
(
    SalesOrderId INT IDENTITY(1,1) PRIMARY KEY,

    OrderNumber NVARCHAR(30) NOT NULL UNIQUE,

    OrderDate DATE NOT NULL,

    CustomerId INT NOT NULL,

    SubTotal DECIMAL(18,2) NOT NULL,

    GrandTotal DECIMAL(18,2) NOT NULL,

    Remarks NVARCHAR(500),

    CreatedBy INT NOT NULL,

    CreatedDate DATETIME NOT NULL DEFAULT(GETDATE()),

    UpdatedDate DATETIME NULL
);
GO