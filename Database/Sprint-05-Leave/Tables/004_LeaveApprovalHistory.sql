SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE leave.LeaveApprovalHistory
(
    LeaveApprovalHistoryId      INT IDENTITY(1,1) NOT NULL,

    LeaveApplicationId          INT NOT NULL,

    ActionTaken                 VARCHAR(20) NOT NULL,

    ActionBy                    VARCHAR(100) NOT NULL,

    ActionDate                  DATETIME NOT NULL DEFAULT(GETDATE()),

    Comments                    VARCHAR(1000) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_LeaveApprovalHistory
        PRIMARY KEY CLUSTERED (LeaveApprovalHistoryId),

    CONSTRAINT CK_LeaveApprovalHistory_Action
        CHECK (ActionTaken IN
        (
            'SUBMITTED',
            'APPROVED',
            'REJECTED',
            'CANCELLED',
            'REOPENED'
        ))
);
GO