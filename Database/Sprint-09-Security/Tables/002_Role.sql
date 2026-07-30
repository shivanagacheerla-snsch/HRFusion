SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.Role
(
    RoleId                  INT IDENTITY(1,1) NOT NULL,

    RoleCode                VARCHAR(50) NOT NULL,

    RoleName                VARCHAR(100) NOT NULL,

    RoleDescription         VARCHAR(500) NULL,

    IsSystemRole            BIT NOT NULL DEFAULT(0),

    IsActive                BIT NOT NULL DEFAULT(1),

    Remarks                 VARCHAR(500) NULL,

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Role
        PRIMARY KEY CLUSTERED (RoleId),

    CONSTRAINT UQ_Role_RoleCode
        UNIQUE (RoleCode),

    CONSTRAINT UQ_Role_RoleName
        UNIQUE (RoleName)
);
GO