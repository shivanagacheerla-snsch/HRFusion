SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.AttendanceStatus
(
    AttendanceStatusId      INT IDENTITY(1,1) NOT NULL,
    AttendanceStatusCode    VARCHAR(20) NOT NULL,
    AttendanceStatusName    VARCHAR(100) NOT NULL,
    Description             VARCHAR(500) NULL,
    DisplayOrder            INT NOT NULL DEFAULT(1),
    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,
    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy              VARCHAR(100) NULL,
    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_AttendanceStatus
        PRIMARY KEY CLUSTERED (AttendanceStatusId),

    CONSTRAINT UQ_AttendanceStatus_Code
        UNIQUE (AttendanceStatusCode),

    CONSTRAINT UQ_AttendanceStatus_Name
        UNIQUE (AttendanceStatusName)
);
GO