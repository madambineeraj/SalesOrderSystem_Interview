CREATE OR ALTER PROCEDURE sp_Login
(
    @Username NVARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        U.UserId,
        U.FullName,
        U.Username,
        U.PasswordHash,
        U.Email,
        U.MobileNo,
        U.RoleId,
        R.RoleName,
        U.IsActive
    FROM Users U
    INNER JOIN Roles R
        ON U.RoleId = R.RoleId
    WHERE U.Username = @Username
      AND U.IsActive = 1;
END
GO