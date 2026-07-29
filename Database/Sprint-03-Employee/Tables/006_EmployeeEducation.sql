CREATE TABLE hr.EmployeeEducation
(
    EmployeeEducationId         INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    EducationLevelId            INT NOT NULL,

    InstitutionName             VARCHAR(250) NOT NULL,

    CourseName                  VARCHAR(250) NOT NULL,

    Specialization              VARCHAR(250) NULL,

    PassingYear                 SMALLINT NOT NULL,

    Percentage                  DECIMAL(5,2) NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeEducation_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeEducation_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeEducation
        PRIMARY KEY CLUSTERED(EmployeeEducationId)
);
GO