CREATE TABLE hr.EmployeeExperience
(
    EmployeeExperienceId        INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    CompanyName                 VARCHAR(250) NOT NULL,

    Designation                 VARCHAR(200) NOT NULL,

    EmploymentFrom              DATE NOT NULL,

    EmploymentTo                DATE NULL,

    LastSalary                  DECIMAL(18,2) NULL,

    ReasonForLeaving            VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeExperience_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeExperience_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeExperience
        PRIMARY KEY CLUSTERED(EmployeeExperienceId)
);
GO