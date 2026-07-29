SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.AttendanceAdjustment
(
    AttendanceAdjustmentId      INT IDENTITY(1,1) NOT NULL,

    AttendanceId                INT NOT NULL,

    EmployeeId                  INT NOT NULL,

    AdjustmentDate              DATE NOT NULL,

    OldCheckInTime              DATETIME NULL,

    NewCheckInTime              DATETIME NULL,

    OldCheckOutTime             DATETIME NULL,

    NewCheckOutTime             DATETIME NULL,

    AdjustmentReasonId          INT NOT NULL,

    Remarks                     VARCHAR(500) NULL,

    RequestedBy                 VARCHAR(100) NOT NULL,

    RequestedDate               DATETIME NOT NULL DEFAULT(GETDATE()),

    ApprovedBy                  VARCHAR(100) NULL,

    ApprovedDate                DATETIME NULL,

    IsApproved                  BIT NOT NULL DEFAULT(0),

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_AttendanceAdjustment
        PRIMARY KEY CLUSTERED (AttendanceAdjustmentId)
);
GO