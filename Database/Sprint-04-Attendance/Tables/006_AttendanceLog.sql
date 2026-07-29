SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.AttendanceLog
(
    AttendanceLogId        INT IDENTITY(1,1) NOT NULL,

    EmployeeId             INT NOT NULL,

    AttendanceDate         DATE NOT NULL,

    PunchDateTime          DATETIME NOT NULL,

    PunchType              VARCHAR(10) NOT NULL,

    DeviceId               VARCHAR(50) NULL,

    DeviceLocation         VARCHAR(100) NULL,

    AttendanceSource       VARCHAR(20) NOT NULL DEFAULT('BIOMETRIC'),

    Remarks                VARCHAR(500) NULL,

    IsActive               BIT NOT NULL DEFAULT(1),

    CreatedBy              VARCHAR(100) NOT NULL,

    CreatedDate            DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy             VARCHAR(100) NULL,

    ModifiedDate           DATETIME NULL,

    CONSTRAINT PK_AttendanceLog
        PRIMARY KEY CLUSTERED (AttendanceLogId)
);
GO