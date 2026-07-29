SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.ContactType
(
    ContactTypeId      INT IDENTITY(1,1) NOT NULL,
    ContactTypeCode    VARCHAR(20) NOT NULL,
    ContactTypeName    VARCHAR(100) NOT NULL,
    Description        VARCHAR(500) NULL,
    DisplayOrder       INT NOT NULL DEFAULT(1),
    IsActive           BIT NOT NULL DEFAULT(1),

    CreatedBy          VARCHAR(100) NOT NULL,
    CreatedDate        DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy         VARCHAR(100) NULL,
    ModifiedDate       DATETIME NULL,

    CONSTRAINT PK_ContactType
        PRIMARY KEY CLUSTERED (ContactTypeId),

    CONSTRAINT UQ_ContactType_Code
        UNIQUE (ContactTypeCode),

    CONSTRAINT UQ_ContactType_Name
        UNIQUE (ContactTypeName)
);
GO