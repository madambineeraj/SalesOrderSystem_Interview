CREATE TABLE SalesOrderItems
(
    SalesOrderItemId INT IDENTITY(1,1) PRIMARY KEY,

    SalesOrderId INT NOT NULL,

    ProductId INT NOT NULL,

    Quantity DECIMAL(18,2) NOT NULL,

    UnitPrice DECIMAL(18,2) NOT NULL,

    LineTotal DECIMAL(18,2) NOT NULL
);
GO