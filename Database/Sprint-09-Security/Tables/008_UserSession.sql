SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.UserSession
(
    UserSessionId              INT IDENTITY(1,1) NOT NULL,

    UserId                     INT NOT NULL,

    LoginHistoryId             INT NOT NULL,

    SessionToken               VARCHAR(500) NOT NULL,

    RefreshToken               VARCHAR(500) NULL,

    SessionStartDateTime       DATETIME NOT NULL DEFAULT(GETDATE()),

    SessionExpiryDateTime      DATETIME NOT NULL,

    LastActivityDateTime       DATETIME NULL,

    LogoutDateTime             DATETIME NULL,

    SessionStatus              VARCHAR(20) NOT NULL DEFAULT('ACTIVE'),

    IPAddress                  VARCHAR(50) NULL,

    DeviceType                 VARCHAR(50) NULL,

    BrowserName                VARCHAR(200) NULL,

    OperatingSystem            VARCHAR(100) NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_UserSession
        PRIMARY KEY CLUSTERED (UserSessionId),

    CONSTRAINT UQ_UserSession_SessionToken
        UNIQUE (SessionToken),

    CONSTRAINT UQ_UserSession_RefreshToken
        UNIQUE (RefreshToken),

    CONSTRAINT CK_UserSession_Status
        CHECK
        (
            SessionStatus IN
            (
                'ACTIVE',
                'EXPIRED',
                'LOGGED OUT',
                'REVOKED'
            )
        ),

    CONSTRAINT CK_UserSession_Expiry
        CHECK
        (
            SessionExpiryDateTime >= SessionStartDateTime
        ),

    CONSTRAINT CK_UserSession_Logout
        CHECK
        (
            LogoutDateTime IS NULL
            OR LogoutDateTime >= SessionStartDateTime
        )
);
GO