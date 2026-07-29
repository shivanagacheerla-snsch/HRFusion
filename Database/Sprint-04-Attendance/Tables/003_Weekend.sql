SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.Weekend
(
    WeekendId               INT IDENTITY(1,1) NOT NULL,

    CompanyId               INT NOT NULL,

    WeekDayNumber           TINYINT NOT NULL,

    IsHalfDay               BIT NOT NULL DEFAULT(0),

    EffectiveFrom           DATE NOT NULL,

    EffectiveTo             DATE NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,
    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy              VARCHAR(100) NULL,
    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Weekend
        PRIMARY KEY CLUSTERED (WeekendId),

    CONSTRAINT CK_Weekend_WeekDay
        CHECK (WeekDayNumber BETWEEN 1 AND 7),

    CONSTRAINT CK_Weekend_EffectiveDates
        CHECK (EffectiveTo IS NULL OR EffectiveTo >= EffectiveFrom)
);
GO