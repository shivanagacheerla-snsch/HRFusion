CREATE TABLE hr.EmployeeDependent
(
    EmployeeDependentId         INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    DependentName               VARCHAR(200) NOT NULL,

    RelationshipId              INT NOT NULL,

    GenderId                    INT NULL,

    DateOfBirth                 DATE NULL,

    Occupation                  VARCHAR(150) NULL,

    IsNominee                   BIT NOT NULL
        CONSTRAINT DF_EmployeeDependent_IsNominee DEFAULT(0),

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeDependent_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeDependent_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeDependent
        PRIMARY KEY CLUSTERED(EmployeeDependentId)
);
GO