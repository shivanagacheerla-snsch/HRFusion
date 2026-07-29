SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.Holiday
(
    HolidayId               INT IDENTITY(1,1) NOT NULL,

    CompanyId               INT NOT NULL,

    HolidayTypeId           INT NOT NULL,

    HolidayCode             VARCHAR(20) NOT NULL,
    HolidayName             VARCHAR(200) NOT NULL,

    HolidayDate             DATE NOT NULL,

    IsOptional              BIT NOT NULL DEFAULT(0),

    Description             VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,
    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy              VARCHAR(100) NULL,
    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Holiday
        PRIMARY KEY CLUSTERED (HolidayId),

    CONSTRAINT UQ_Holiday_Code
        UNIQUE (HolidayCode)
);
GO