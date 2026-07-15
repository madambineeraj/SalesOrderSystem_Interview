
/*==============================================================
  Users
==============================================================*/

CREATE TABLE Users
(
    UserId INT IDENTITY(1,1) PRIMARY KEY,

    FullName NVARCHAR(100) NOT NULL,

    Username NVARCHAR(50) NOT NULL UNIQUE,

    PasswordHash NVARCHAR(500) NOT NULL,

    Email NVARCHAR(100) NULL,

    MobileNo NVARCHAR(20) NULL,

    RoleId INT NOT NULL,

    IsActive BIT NOT NULL DEFAULT(1),

    CreatedDate DATETIME NOT NULL DEFAULT(GETDATE()),

    UpdatedDate DATETIME NULL
);