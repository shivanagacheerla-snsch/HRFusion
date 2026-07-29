CREATE TABLE hr.EmployeeDocument
(
    EmployeeDocumentId          INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    DocumentTypeId              INT NOT NULL,

    DocumentNumber              VARCHAR(100) NOT NULL,

    IssueDate                   DATE NULL,

    ExpiryDate                  DATE NULL,

    IssuedBy                    VARCHAR(200) NULL,

    DocumentPath                VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeDocument_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeDocument_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeDocument
        PRIMARY KEY CLUSTERED(EmployeeDocumentId)
);
GO