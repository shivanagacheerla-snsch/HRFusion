SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.Shift
(
    ShiftId                  INT IDENTITY(1,1) NOT NULL,

    ShiftCode                VARCHAR(20) NOT NULL,
    ShiftName                VARCHAR(100) NOT NULL,

    ShiftTypeId              INT NOT NULL,

    StartTime                TIME NOT NULL,
    EndTime                  TIME NOT NULL,

    BreakDurationMinutes     SMALLINT NOT NULL DEFAULT(60),

    WorkingHours             DECIMAL(4,2) NOT NULL,

    GraceInMinutes           SMALLINT NOT NULL DEFAULT(0),
    GraceOutMinutes          SMALLINT NOT NULL DEFAULT(0),

    MinimumHalfDayHours      DECIMAL(4,2) NOT NULL,
    MinimumFullDayHours      DECIMAL(4,2) NOT NULL,

    IsNightShift             BIT NOT NULL DEFAULT(0),
    CrossDayShift            BIT NOT NULL DEFAULT(0),

    OvertimeAllowed          BIT NOT NULL DEFAULT(0),

    IsActive                 BIT NOT NULL DEFAULT(1),

    CreatedBy                VARCHAR(100) NOT NULL,
    CreatedDate              DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy               VARCHAR(100) NULL,
    ModifiedDate             DATETIME NULL,

    CONSTRAINT PK_Shift
        PRIMARY KEY CLUSTERED (ShiftId),

    CONSTRAINT UQ_Shift_Code
        UNIQUE (ShiftCode),

    CONSTRAINT UQ_Shift_Name
        UNIQUE (ShiftName)
);
GO