SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.Permission
(
    PermissionId           INT IDENTITY(1,1) NOT NULL,

    PermissionCode         VARCHAR(100) NOT NULL,

    PermissionName         VARCHAR(150) NOT NULL,

    ModuleName             VARCHAR(50) NOT NULL,

    PermissionDescription  VARCHAR(500) NULL,

    IsSystemPermission     BIT NOT NULL DEFAULT(1),

    IsActive               BIT NOT NULL DEFAULT(1),

    Remarks                VARCHAR(500) NULL,

    CreatedBy              VARCHAR(100) NOT NULL,

    CreatedDate            DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy             VARCHAR(100) NULL,

    ModifiedDate           DATETIME NULL,

    CONSTRAINT PK_Permission
        PRIMARY KEY CLUSTERED (PermissionId),

    CONSTRAINT UQ_Permission_Code
        UNIQUE (PermissionCode),

    CONSTRAINT UQ_Permission_Name
        UNIQUE (PermissionName),

    CONSTRAINT CK_Permission_Module
        CHECK
        (
            ModuleName IN
            (
                'LOOKUP',
                'ORGANIZATION',
                'HR',
                'RECRUITMENT',
                'PERFORMANCE',
                'ATTENDANCE',
                'LEAVE',
                'PAYROLL',
                'ASSET',
                'SECURITY',
                'REPORTS'
            )
        )
);
GO