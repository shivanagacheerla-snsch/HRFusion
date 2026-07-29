SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.EmployeeSalary
(
    EmployeeSalaryId           INT IDENTITY(1,1) NOT NULL,

    EmployeeId                 INT NOT NULL,

    SalaryStructureId          INT NOT NULL,

    EffectiveFrom              DATE NOT NULL,

    EffectiveTo                DATE NULL,

    BasicSalary                DECIMAL(18,2) NOT NULL,

    GrossSalary                DECIMAL(18,2) NOT NULL,

    NetSalary                  DECIMAL(18,2) NULL,

    CurrencyId                 INT NOT NULL,

    SalaryRevisionNo           INT NOT NULL DEFAULT(1),

    RevisionReason             VARCHAR(500) NULL,

    IsCurrent                  BIT NOT NULL DEFAULT(1),

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_EmployeeSalary
        PRIMARY KEY CLUSTERED (EmployeeSalaryId),

    CONSTRAINT CK_EmployeeSalary_Dates
        CHECK (EffectiveTo IS NULL OR EffectiveTo >= EffectiveFrom),

    CONSTRAINT CK_EmployeeSalary_BasicSalary
        CHECK (BasicSalary >= 0),

    CONSTRAINT CK_EmployeeSalary_GrossSalary
        CHECK (GrossSalary >= 0),

    CONSTRAINT CK_EmployeeSalary_NetSalary
        CHECK (NetSalary IS NULL OR NetSalary >= 0)
);
GO