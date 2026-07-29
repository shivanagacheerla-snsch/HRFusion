SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE leave.LeaveBalance
(
    LeaveBalanceId             INT IDENTITY(1,1) NOT NULL,

    EmployeeId                 INT NOT NULL,

    LeavePolicyId              INT NOT NULL,

    LeaveYear                  SMALLINT NOT NULL,

    OpeningBalance             DECIMAL(5,2) NOT NULL DEFAULT(0),

    EarnedLeave                DECIMAL(5,2) NOT NULL DEFAULT(0),

    AvailedLeave               DECIMAL(5,2) NOT NULL DEFAULT(0),

    EncashedLeave              DECIMAL(5,2) NOT NULL DEFAULT(0),

    CarryForwardLeave          DECIMAL(5,2) NOT NULL DEFAULT(0),

    CurrentBalance             DECIMAL(5,2) NOT NULL DEFAULT(0),

    LastUpdatedDate            DATETIME NOT NULL DEFAULT(GETDATE()),

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_LeaveBalance
        PRIMARY KEY CLUSTERED (LeaveBalanceId),

    CONSTRAINT UQ_LeaveBalance
        UNIQUE (EmployeeId, LeavePolicyId, LeaveYear),

    CONSTRAINT CK_LeaveBalance_OpeningBalance
        CHECK (OpeningBalance >= 0),

    CONSTRAINT CK_LeaveBalance_EarnedLeave
        CHECK (EarnedLeave >= 0),

    CONSTRAINT CK_LeaveBalance_AvailedLeave
        CHECK (AvailedLeave >= 0),

    CONSTRAINT CK_LeaveBalance_EncashedLeave
        CHECK (EncashedLeave >= 0),

    CONSTRAINT CK_LeaveBalance_CarryForwardLeave
        CHECK (CarryForwardLeave >= 0),

    CONSTRAINT CK_LeaveBalance_CurrentBalance
        CHECK (CurrentBalance >= 0)
);
GO