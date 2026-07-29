SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.SalaryStructureDetail
(
    SalaryStructureDetailId     INT IDENTITY(1,1) NOT NULL,

    SalaryStructureId           INT NOT NULL,

    PayComponentId              INT NOT NULL,

    CalculationType             VARCHAR(20) NOT NULL,

    Amount                      DECIMAL(18,2) NULL,

    Percentage                  DECIMAL(10,2) NULL,

    Formula                     VARCHAR(500) NULL,

    DisplayOrder                INT NOT NULL DEFAULT(1),

    IsActive                    BIT NOT NULL DEFAULT(1),

    Remarks                     VARCHAR(500) NULL,

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_SalaryStructureDetail
        PRIMARY KEY CLUSTERED (SalaryStructureDetailId),

    CONSTRAINT UQ_SalaryStructureDetail
        UNIQUE (SalaryStructureId, PayComponentId),

    CONSTRAINT CK_SalaryStructureDetail_CalculationType
        CHECK (CalculationType IN ('FIXED','PERCENTAGE','FORMULA')),

    CONSTRAINT CK_SalaryStructureDetail_Amount
        CHECK (Amount IS NULL OR Amount >= 0),

    CONSTRAINT CK_SalaryStructureDetail_Percentage
        CHECK (Percentage IS NULL OR Percentage >= 0)
);
GO