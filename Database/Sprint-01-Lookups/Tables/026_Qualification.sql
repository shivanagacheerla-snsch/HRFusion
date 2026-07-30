SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE lookup.Qualification
(
    QualificationId        INT IDENTITY(1,1) NOT NULL,

    QualificationCode      VARCHAR(20) NOT NULL,

    QualificationName      VARCHAR(100) NOT NULL,

    DisplayOrder           INT NOT NULL DEFAULT(1),

    IsActive               BIT NOT NULL DEFAULT(1),

    CreatedBy              VARCHAR(100) NOT NULL,

    CreatedDate            DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy             VARCHAR(100) NULL,

    ModifiedDate           DATETIME NULL,

    CONSTRAINT PK_Qualification
        PRIMARY KEY CLUSTERED (QualificationId),

    CONSTRAINT UQ_Qualification_Code
        UNIQUE (QualificationCode),

    CONSTRAINT UQ_Qualification_Name
        UNIQUE (QualificationName)
);
GO