SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE security.PasswordHistory
(
    PasswordHistoryId         INT IDENTITY(1,1) NOT NULL,

    UserId                    INT NOT NULL,

    PasswordHash              VARCHAR(500) NOT NULL,

    PasswordSalt              VARCHAR(500) NULL,

    PasswordChangedDate       DATETIME NOT NULL DEFAULT(GETDATE()),

    ChangedBy                 INT NULL,

    IsActive                  BIT NOT NULL DEFAULT(1),

    Remarks                   VARCHAR(500) NULL,

    CreatedBy                 VARCHAR(100) NOT NULL,

    CreatedDate               DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                VARCHAR(100) NULL,

    ModifiedDate              DATETIME NULL,

    CONSTRAINT PK_PasswordHistory
        PRIMARY KEY CLUSTERED (PasswordHistoryId)
);
GO