CREATE TABLE lookup.SkillLevel
(
    SkillLevelId      INT IDENTITY(1,1) NOT NULL,

    SkillLevelCode    VARCHAR(20) NOT NULL,

    SkillLevelName    VARCHAR(100) NOT NULL,

    Description       VARCHAR(250) NULL,

    DisplayOrder      INT NOT NULL DEFAULT(0),

    IsActive          BIT NOT NULL DEFAULT(1),

    CreatedBy         INT NOT NULL,

    CreatedDate       DATETIME2 NOT NULL DEFAULT(SYSDATETIME()),

    ModifiedBy        INT NULL,

    ModifiedDate      DATETIME2 NULL,

    CONSTRAINT PK_SkillLevel
        PRIMARY KEY(SkillLevelId),

    CONSTRAINT UQ_SkillLevel_Code
        UNIQUE(SkillLevelCode),

    CONSTRAINT UQ_SkillLevel_Name
        UNIQUE(SkillLevelName)
);
GO