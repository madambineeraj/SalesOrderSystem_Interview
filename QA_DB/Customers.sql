CREATE TABLE Customers
(
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,

    CustomerName NVARCHAR(150) NOT NULL,

    Address NVARCHAR(300),

    Phone NVARCHAR(20),

    Email NVARCHAR(100),

    IsActive BIT DEFAULT(1)
);
GO