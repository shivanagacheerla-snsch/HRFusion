SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE leave.LeaveApplication
(
    LeaveApplicationId         INT IDENTITY(1,1) NOT NULL,

    LeaveBalanceId             INT NOT NULL,

    EmployeeId                 INT NOT NULL,

    ApplicationNumber          VARCHAR(30) NOT NULL,

    FromDate                   DATE NOT NULL,

    ToDate                     DATE NOT NULL,

    TotalDays                  DECIMAL(5,2) NOT NULL,

    IsHalfDay                  BIT NOT NULL DEFAULT(0),

    HalfDaySession             VARCHAR(20) NULL,

    Reason                     VARCHAR(1000) NULL,

    AttachmentPath             VARCHAR(500) NULL,

    ApplicationStatus          VARCHAR(20) NOT NULL DEFAULT('PENDING'),

    AppliedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ApprovedBy                 VARCHAR(100) NULL,

    ApprovedDate               DATETIME NULL,

    RejectionReason            VARCHAR(1000) NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_LeaveApplication
        PRIMARY KEY CLUSTERED (LeaveApplicationId),

    CONSTRAINT UQ_LeaveApplication_Number
        UNIQUE (ApplicationNumber),

    CONSTRAINT CK_LeaveApplication_Dates
        CHECK (ToDate >= FromDate),

    CONSTRAINT CK_LeaveApplication_TotalDays
        CHECK (TotalDays > 0),

    CONSTRAINT CK_LeaveApplication_Status
        CHECK (ApplicationStatus IN
        (
            'PENDING',
            'APPROVED',
            'REJECTED',
            'CANCELLED'
        )),

    CONSTRAINT CK_LeaveApplication_HalfDay
        CHECK
        (
            HalfDaySession IS NULL
            OR HalfDaySession IN ('FIRST HALF','SECOND HALF')
        )
);
GO