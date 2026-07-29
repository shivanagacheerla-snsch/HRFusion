SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.Attendance
(
    AttendanceId                INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    AttendanceDate              DATE NOT NULL,

    ShiftId                     INT NOT NULL,

    AttendanceStatusId          INT NOT NULL,

    CheckInTime                 DATETIME NULL,

    CheckOutTime                DATETIME NULL,

    TotalWorkingHours           DECIMAL(5,2) NULL,

    LateMinutes                 SMALLINT NOT NULL DEFAULT(0),

    EarlyOutMinutes             SMALLINT NOT NULL DEFAULT(0),

    OvertimeMinutes             SMALLINT NOT NULL DEFAULT(0),

    IsManualEntry               BIT NOT NULL DEFAULT(0),

    Remarks                     VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_Attendance
        PRIMARY KEY CLUSTERED (AttendanceId),

    CONSTRAINT UQ_Attendance_EmployeeDate
        UNIQUE (EmployeeId, AttendanceDate),

    CONSTRAINT CK_Attendance_WorkingHours
        CHECK (TotalWorkingHours IS NULL OR TotalWorkingHours >= 0),

    CONSTRAINT CK_Attendance_LateMinutes
        CHECK (LateMinutes >= 0),

    CONSTRAINT CK_Attendance_EarlyOutMinutes
        CHECK (EarlyOutMinutes >= 0),

    CONSTRAINT CK_Attendance_OvertimeMinutes
        CHECK (OvertimeMinutes >= 0)
);
GO