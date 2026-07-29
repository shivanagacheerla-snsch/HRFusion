SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.PayrollAdjustment
(
    PayrollAdjustmentId      INT IDENTITY(1,1) NOT NULL,

    EmployeeId               INT NOT NULL,

    PayrollId                INT NULL,

    PayComponentId           INT NOT NULL,

    AdjustmentType           VARCHAR(20) NOT NULL,

    AdjustmentDate           DATE NOT NULL,

    Amount                   DECIMAL(18,2) NOT NULL,

    IsTaxable                BIT NOT NULL DEFAULT(0),

    IsProcessed              BIT NOT NULL DEFAULT(0),

    ProcessedDate            DATETIME NULL,

    Remarks                  VARCHAR(500) NULL,

    IsActive                 BIT NOT NULL DEFAULT(1),

    CreatedBy                VARCHAR(100) NOT NULL,

    CreatedDate              DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy               VARCHAR(100) NULL,

    ModifiedDate             DATETIME NULL,

    CONSTRAINT PK_PayrollAdjustment
        PRIMARY KEY CLUSTERED (PayrollAdjustmentId),

    CONSTRAINT CK_PayrollAdjustment_AdjustmentType
        CHECK (AdjustmentType IN
        (
            'BONUS',
            'INCENTIVE',
            'ARREARS',
            'DEDUCTION',
            'RECOVERY',
            'CORRECTION'
        )),

    CONSTRAINT CK_PayrollAdjustment_Amount
        CHECK (Amount > 0)
);
GO