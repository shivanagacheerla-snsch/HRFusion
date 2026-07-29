SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.ShiftType
(
    ShiftTypeId         INT IDENTITY(1,1) NOT NULL,
    ShiftTypeCode       VARCHAR(20) NOT NULL,
    ShiftTypeName       VARCHAR(100) NOT NULL,
    Description         VARCHAR(500) NULL,
    DisplayOrder        INT NOT NULL DEFAULT(1),
    IsActive            BIT NOT NULL DEFAULT(1),

    CreatedBy           VARCHAR(100) NOT NULL,
    CreatedDate         DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy          VARCHAR(100) NULL,
    ModifiedDate        DATETIME NULL,

    CONSTRAINT PK_ShiftType
        PRIMARY KEY CLUSTERED (ShiftTypeId),

    CONSTRAINT UQ_ShiftType_Code
        UNIQUE (ShiftTypeCode),

    CONSTRAINT UQ_ShiftType_Name
        UNIQUE (ShiftTypeName)
);
GO