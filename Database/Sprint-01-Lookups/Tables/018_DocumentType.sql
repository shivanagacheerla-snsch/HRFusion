CREATE TABLE lookup.DocumentType
(
    DocumentTypeId      INT IDENTITY(1,1) NOT NULL,

    DocumentTypeCode    VARCHAR(30) NOT NULL,

    DocumentTypeName    VARCHAR(100) NOT NULL,

    Description         VARCHAR(250) NULL,

    DisplayOrder        INT NOT NULL
        CONSTRAINT DF_DocumentType_DisplayOrder DEFAULT(0),

    IsActive            BIT NOT NULL
        CONSTRAINT DF_DocumentType_IsActive DEFAULT(1),

    CreatedBy           INT NOT NULL,

    CreatedDate         DATETIME2 NOT NULL
        CONSTRAINT DF_DocumentType_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy          INT NULL,

    ModifiedDate        DATETIME2 NULL,

    CONSTRAINT PK_DocumentType
        PRIMARY KEY CLUSTERED (DocumentTypeId),

    CONSTRAINT UQ_DocumentType_Code
        UNIQUE (DocumentTypeCode),

    CONSTRAINT UQ_DocumentType_Name
        UNIQUE (DocumentTypeName)
);