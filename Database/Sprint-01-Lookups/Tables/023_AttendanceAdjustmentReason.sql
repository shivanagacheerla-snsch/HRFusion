SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.AttendanceAdjustmentReason
(
    AttendanceAdjustmentReasonId      INT IDENTITY(1,1) NOT NULL,
    AdjustmentReasonCode              VARCHAR(20) NOT NULL,
    AdjustmentReasonName              VARCHAR(100) NOT NULL,
    Description                       VARCHAR(500) NULL,
    DisplayOrder                      INT NOT NULL DEFAULT(1),
    IsActive                          BIT NOT NULL DEFAULT(1),

    CreatedBy                         VARCHAR(100) NOT NULL,
    CreatedDate                       DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy                        VARCHAR(100) NULL,
    ModifiedDate                      DATETIME NULL,

    CONSTRAINT PK_AttendanceAdjustmentReason
        PRIMARY KEY CLUSTERED (AttendanceAdjustmentReasonId),

    CONSTRAINT UQ_AttendanceAdjustmentReason_Code
        UNIQUE (AdjustmentReasonCode),

    CONSTRAINT UQ_AttendanceAdjustmentReason_Name
        UNIQUE (AdjustmentReasonName)
);
GO