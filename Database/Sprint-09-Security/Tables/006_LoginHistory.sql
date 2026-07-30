SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.LoginHistory
(
    LoginHistoryId            INT IDENTITY(1,1) NOT NULL,

    UserId                    INT NOT NULL,

    LoginDateTime             DATETIME NOT NULL DEFAULT(GETDATE()),

    LogoutDateTime            DATETIME NULL,

    LoginStatus               VARCHAR(20) NOT NULL,

    FailureReason             VARCHAR(500) NULL,

    IPAddress                 VARCHAR(50) NULL,

    BrowserName               VARCHAR(200) NULL,

    OperatingSystem           VARCHAR(100) NULL,

    DeviceType                VARCHAR(50) NULL,

    SessionId                 VARCHAR(200) NULL,

    Remarks                   VARCHAR(500) NULL,

    CreatedBy                 VARCHAR(100) NOT NULL,

    CreatedDate               DATETIME NOT NULL DEFAULT(GETDATE()),

    CONSTRAINT PK_LoginHistory
        PRIMARY KEY CLUSTERED (LoginHistoryId),

    CONSTRAINT CK_LoginHistory_Status
        CHECK
        (
            LoginStatus IN
            (
                'SUCCESS',
                'FAILED',
                'LOCKED',
                'LOGOUT',
                'SESSION EXPIRED'
            )
        ),

    CONSTRAINT CK_LoginHistory_Logout
        CHECK
        (
            LogoutDateTime IS NULL
            OR LogoutDateTime >= LoginDateTime
        )
);
GO