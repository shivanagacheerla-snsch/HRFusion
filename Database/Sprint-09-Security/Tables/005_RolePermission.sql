SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.RolePermission
(
    RolePermissionId          INT IDENTITY(1,1) NOT NULL,

    RoleId                    INT NOT NULL,

    PermissionId              INT NOT NULL,

    IsAllowed                 BIT NOT NULL DEFAULT(1),

    IsActive                  BIT NOT NULL DEFAULT(1),

    Remarks                   VARCHAR(500) NULL,

    CreatedBy                 VARCHAR(100) NOT NULL,

    CreatedDate               DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                VARCHAR(100) NULL,

    ModifiedDate              DATETIME NULL,

    CONSTRAINT PK_RolePermission
        PRIMARY KEY CLUSTERED (RolePermissionId),

    CONSTRAINT UQ_RolePermission
        UNIQUE
        (
            RoleId,
            PermissionId
        )
);
GO