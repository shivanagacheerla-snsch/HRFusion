CREATE TABLE hr.EmployeeSalary
(
    EmployeeSalaryId            INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    EffectiveFrom               DATE NOT NULL,

    BasicSalary                 DECIMAL(18,2) NOT NULL,

    HouseRentAllowance          DECIMAL(18,2) NULL,

    TransportAllowance          DECIMAL(18,2) NULL,

    MedicalAllowance            DECIMAL(18,2) NULL,

    OtherAllowance              DECIMAL(18,2) NULL,

    GrossSalary                 DECIMAL(18,2) NOT NULL,

    CurrencyId                  INT NOT NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeSalary_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeSalary_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeSalary
        PRIMARY KEY CLUSTERED(EmployeeSalaryId)
);
GO