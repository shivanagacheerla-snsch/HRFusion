SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE integration.AuditLog
(
    AuditLogId              INT IDENTITY(1,1) NOT NULL,

    AuditReferenceNo        VARCHAR(50) NOT NULL,

    UserId                  INT NULL,

    EntityName              VARCHAR(100) NOT NULL,

    EntityId                INT NOT NULL,

    OperationType           VARCHAR(20) NOT NULL,

    OldValue                NVARCHAR(MAX) NULL,

    NewValue                NVARCHAR(MAX) NULL,

    IPAddress               VARCHAR(50) NULL,

    BrowserName             VARCHAR(200) NULL,

    OperatingSystem         VARCHAR(200) NULL,

    DeviceType              VARCHAR(50) NULL,

    ActivityDateTime        DATETIME NOT NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL
                                CONSTRAINT DF_AuditLog_IsActive
                                DEFAULT (1),

    CreatedBy               VARCHAR(50) NOT NULL,

    CreatedDate             DATETIME NOT NULL
                                CONSTRAINT DF_AuditLog_CreatedDate
                                DEFAULT (GETDATE()),

    ModifiedBy              VARCHAR(50) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_AuditLog
        PRIMARY KEY CLUSTERED (AuditLogId),

    CONSTRAINT UQ_AuditLog_AuditReferenceNo
        UNIQUE (AuditReferenceNo),

    CONSTRAINT CK_AuditLog_OperationType
        CHECK
        (
            OperationType IN
            (
                'INSERT',
                'UPDATE',
                'DELETE',
                'LOGIN',
                'LOGOUT'
            )
        )
);
GO