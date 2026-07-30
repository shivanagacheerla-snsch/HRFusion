SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.[User]
(
    UserId                  INT IDENTITY(1,1) NOT NULL,

    EmployeeId              INT NOT NULL,

    UserName                VARCHAR(100) NOT NULL,

    EmailAddress            VARCHAR(255) NOT NULL,

    PasswordHash            VARCHAR(500) NOT NULL,

    PasswordSalt            VARCHAR(500) NULL,

    IsLocked                BIT NOT NULL DEFAULT(0),

    LockDate                DATETIME NULL,

    FailedLoginAttempts     SMALLINT NOT NULL DEFAULT(0),

    LastLoginDate           DATETIME NULL,

    PasswordChangedDate     DATETIME NULL,

    IsFirstLogin            BIT NOT NULL DEFAULT(1),

    IsPasswordExpired       BIT NOT NULL DEFAULT(0),

    IsActive                BIT NOT NULL DEFAULT(1),

    Remarks                 VARCHAR(500) NULL,

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_User
        PRIMARY KEY CLUSTERED (UserId),

    CONSTRAINT UQ_User_Employee
        UNIQUE (EmployeeId),

    CONSTRAINT UQ_User_UserName
        UNIQUE (UserName),

    CONSTRAINT UQ_User_Email
        UNIQUE (EmailAddress),

    CONSTRAINT CK_User_FailedAttempts
        CHECK (FailedLoginAttempts >= 0)
);
GO