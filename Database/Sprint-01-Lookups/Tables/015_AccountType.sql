CREATE TABLE lookup.AccountType
(
    AccountTypeId      INT IDENTITY(1,1) NOT NULL,

    AccountTypeCode    VARCHAR(20) NOT NULL,

    AccountTypeName    VARCHAR(100) NOT NULL,

    Description        VARCHAR(250) NULL,

    DisplayOrder       INT NOT NULL DEFAULT(0),

    IsActive           BIT NOT NULL DEFAULT(1),

    CreatedBy          INT NOT NULL,

    CreatedDate        DATETIME2 NOT NULL DEFAULT(SYSDATETIME()),

    ModifiedBy         INT NULL,

    ModifiedDate       DATETIME2 NULL,

    CONSTRAINT PK_AccountType
        PRIMARY KEY(AccountTypeId),

    CONSTRAINT UQ_AccountType_Code
        UNIQUE(AccountTypeCode),

    CONSTRAINT UQ_AccountType_Name
        UNIQUE(AccountTypeName)
);
GO