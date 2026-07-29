SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.Payroll
(
    PayrollId               INT IDENTITY(1,1) NOT NULL,

    EmployeeId              INT NOT NULL,

    EmployeeSalaryId        INT NOT NULL,

    PayrollMonth            TINYINT NOT NULL,

    PayrollYear             SMALLINT NOT NULL,

    PayrollStartDate        DATE NOT NULL,

    PayrollEndDate          DATE NOT NULL,

    GrossSalary             DECIMAL(18,2) NOT NULL,

    TotalEarnings           DECIMAL(18,2) NOT NULL DEFAULT(0),

    TotalDeductions         DECIMAL(18,2) NOT NULL DEFAULT(0),

    NetSalary               DECIMAL(18,2) NOT NULL,

    PayrollStatus           VARCHAR(20) NOT NULL DEFAULT('DRAFT'),

    ProcessedDate           DATETIME NULL,

    PaidDate                DATE NULL,

    PaymentReferenceNo      VARCHAR(100) NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Payroll
        PRIMARY KEY CLUSTERED (PayrollId),

    CONSTRAINT UQ_Payroll_Employee_Period
        UNIQUE (EmployeeId, PayrollMonth, PayrollYear),

    CONSTRAINT CK_Payroll_Month
        CHECK (PayrollMonth BETWEEN 1 AND 12),

    CONSTRAINT CK_Payroll_Year
        CHECK (PayrollYear >= 2000),

    CONSTRAINT CK_Payroll_Dates
        CHECK (PayrollEndDate >= PayrollStartDate),

    CONSTRAINT CK_Payroll_GrossSalary
        CHECK (GrossSalary >= 0),

    CONSTRAINT CK_Payroll_TotalEarnings
        CHECK (TotalEarnings >= 0),

    CONSTRAINT CK_Payroll_TotalDeductions
        CHECK (TotalDeductions >= 0),

    CONSTRAINT CK_Payroll_NetSalary
        CHECK (NetSalary >= 0),

    CONSTRAINT CK_Payroll_Status
        CHECK (PayrollStatus IN
        (
            'DRAFT',
            'PROCESSED',
            'APPROVED',
            'PAID',
            'CANCELLED'
        ))
);
GO