CREATE TABLE lookup.EducationLevel
(
    EducationLevelId      INT IDENTITY(1,1) NOT NULL,

    EducationLevelCode    VARCHAR(20) NOT NULL,

    EducationLevelName    VARCHAR(100) NOT NULL,

    Description           VARCHAR(250) NULL,

    DisplayOrder          INT NOT NULL DEFAULT(0),

    IsActive              BIT NOT NULL DEFAULT(1),

    CreatedBy             INT NOT NULL,

    CreatedDate           DATETIME2 NOT NULL DEFAULT(SYSDATETIME()),

    ModifiedBy            INT NULL,

    ModifiedDate          DATETIME2 NULL,

    CONSTRAINT PK_EducationLevel
        PRIMARY KEY(EducationLevelId),

    CONSTRAINT UQ_EducationLevel_Code
        UNIQUE(EducationLevelCode),

    CONSTRAINT UQ_EducationLevel_Name
        UNIQUE(EducationLevelName)
);
GO