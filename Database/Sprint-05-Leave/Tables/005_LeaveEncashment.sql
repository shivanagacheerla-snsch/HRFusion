SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE leave.LeaveEncashment
(
    LeaveEncashmentId           INT IDENTITY(1,1) NOT NULL,

    LeaveBalanceId              INT NOT NULL,

    EmployeeId                  INT NOT NULL,

    EncashmentNumber            VARCHAR(30) NOT NULL,

    EncashmentDate              DATE NOT NULL,

    LeaveDays                   DECIMAL(5,2) NOT NULL,

    Amount                      DECIMAL(18,2) NOT NULL,

    Status                      VARCHAR(20) NOT NULL DEFAULT('PENDING'),

    RequestedBy                 VARCHAR(100) NOT NULL,

    RequestedDate               DATETIME NOT NULL DEFAULT(GETDATE()),

    ApprovedBy                  VARCHAR(100) NULL,

    ApprovedDate                DATETIME NULL,

    Remarks                     VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_LeaveEncashment
        PRIMARY KEY CLUSTERED (LeaveEncashmentId),

    CONSTRAINT UQ_LeaveEncashment_Number
        UNIQUE (EncashmentNumber),

    CONSTRAINT CK_LeaveEncashment_Days
        CHECK (LeaveDays > 0),

    CONSTRAINT CK_LeaveEncashment_Amount
        CHECK (Amount >= 0),

    CONSTRAINT CK_LeaveEncashment_Status
        CHECK
        (
            Status IN
            (
                'PENDING',
                'APPROVED',
                'REJECTED',
                'PAID'
            )
        )
);
GO