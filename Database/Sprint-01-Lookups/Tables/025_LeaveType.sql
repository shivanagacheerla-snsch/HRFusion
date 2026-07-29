SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.LeaveType
(
    LeaveTypeId            INT IDENTITY(1,1) NOT NULL,

    LeaveTypeCode          VARCHAR(20) NOT NULL,

    LeaveTypeName          VARCHAR(100) NOT NULL,

    Description            VARCHAR(500) NULL,

    DisplayOrder           INT NOT NULL DEFAULT(1),

    IsActive               BIT NOT NULL DEFAULT(1),

    CreatedBy              VARCHAR(100) NOT NULL,

    CreatedDate            DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy             VARCHAR(100) NULL,

    ModifiedDate           DATETIME NULL,

    CONSTRAINT PK_LeaveType
        PRIMARY KEY CLUSTERED (LeaveTypeId),

    CONSTRAINT UQ_LeaveType_Code
        UNIQUE (LeaveTypeCode),

    CONSTRAINT UQ_LeaveType_Name
        UNIQUE (LeaveTypeName)
);
GO