SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.SalaryStructure
(
    SalaryStructureId           INT IDENTITY(1,1) NOT NULL,

    StructureCode               VARCHAR(20) NOT NULL,

    StructureName               VARCHAR(100) NOT NULL,

    Description                 VARCHAR(500) NULL,

    EffectiveFrom               DATE NOT NULL,

    EffectiveTo                 DATE NULL,

    IsDefault                   BIT NOT NULL DEFAULT(0),

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_SalaryStructure
        PRIMARY KEY CLUSTERED (SalaryStructureId),

    CONSTRAINT UQ_SalaryStructure_StructureCode
        UNIQUE (StructureCode),

    CONSTRAINT UQ_SalaryStructure_StructureName
        UNIQUE (StructureName),

    CONSTRAINT CK_SalaryStructure_EffectiveDates
        CHECK (EffectiveTo IS NULL OR EffectiveTo >= EffectiveFrom)
);
GO