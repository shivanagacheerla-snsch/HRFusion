SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.HolidayType
(
    HolidayTypeId       INT IDENTITY(1,1) NOT NULL,
    HolidayTypeCode     VARCHAR(20) NOT NULL,
    HolidayTypeName     VARCHAR(100) NOT NULL,
    Description         VARCHAR(500) NULL,
    DisplayOrder        INT NOT NULL DEFAULT(1),
    IsActive            BIT NOT NULL DEFAULT(1),

    CreatedBy           VARCHAR(100) NOT NULL,
    CreatedDate         DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy          VARCHAR(100) NULL,
    ModifiedDate        DATETIME NULL,

    CONSTRAINT PK_HolidayType
        PRIMARY KEY CLUSTERED (HolidayTypeId),

    CONSTRAINT UQ_HolidayType_Code
        UNIQUE (HolidayTypeCode),

    CONSTRAINT UQ_HolidayType_Name
        UNIQUE (HolidayTypeName)
);
GO