SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.UserRole
(
    UserRoleId              INT IDENTITY(1,1) NOT NULL,

    UserId                  INT NOT NULL,

    RoleId                  INT NOT NULL,

    EffectiveFrom           DATE NOT NULL,

    EffectiveTo             DATE NULL,

    IsDefaultRole           BIT NOT NULL DEFAULT(0),

    IsActive                BIT NOT NULL DEFAULT(1),

    Remarks                 VARCHAR(500) NULL,

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_UserRole
        PRIMARY KEY CLUSTERED (UserRoleId),

    CONSTRAINT UQ_UserRole
        UNIQUE
        (
            UserId,
            RoleId
        ),

    CONSTRAINT CK_UserRole_EffectiveDates
        CHECK
        (
            EffectiveTo IS NULL
            OR EffectiveTo >= EffectiveFrom
        )
);
GO