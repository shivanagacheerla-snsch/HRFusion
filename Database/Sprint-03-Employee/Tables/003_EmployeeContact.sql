CREATE TABLE hr.EmployeeContact
(
    EmployeeContactId          INT IDENTITY(1,1) NOT NULL,

    EmployeeId                 INT NOT NULL,

    ContactTypeId              INT NOT NULL,

    ContactValue               VARCHAR(200) NOT NULL,

    IsPrimary                  BIT NOT NULL
        CONSTRAINT DF_EmployeeContact_IsPrimary DEFAULT (0),

    IsActive                   BIT NOT NULL
        CONSTRAINT DF_EmployeeContact_IsActive DEFAULT (1),

    CreatedBy                  INT NOT NULL,

    CreatedDate                DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeContact_CreatedDate DEFAULT (SYSDATETIME()),

    ModifiedBy                 INT NULL,
    ModifiedDate               DATETIME2 NULL,

    CONSTRAINT PK_EmployeeContact
        PRIMARY KEY CLUSTERED (EmployeeContactId)
);
GO