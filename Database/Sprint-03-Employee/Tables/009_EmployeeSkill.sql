CREATE TABLE hr.EmployeeSkill
(
    EmployeeSkillId             INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    SkillName                   VARCHAR(200) NOT NULL,

    SkillLevelId                INT NOT NULL,

    ExperienceYears             DECIMAL(5,2) NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeSkill_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeSkill_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeSkill
        PRIMARY KEY CLUSTERED(EmployeeSkillId)
);
GO