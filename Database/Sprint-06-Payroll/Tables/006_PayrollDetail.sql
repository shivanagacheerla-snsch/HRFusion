SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.PayrollDetail
(
    PayrollDetailId         INT IDENTITY(1,1) NOT NULL,

    PayrollId               INT NOT NULL,

    PayComponentId          INT NOT NULL,

    CalculationType         VARCHAR(20) NOT NULL,

    Quantity                DECIMAL(18,2) NULL,

    Rate                    DECIMAL(18,2) NULL,

    Percentage              DECIMAL(10,2) NULL,

    Amount                  DECIMAL(18,2) NOT NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_PayrollDetail
        PRIMARY KEY CLUSTERED (PayrollDetailId),

    CONSTRAINT UQ_PayrollDetail
        UNIQUE (PayrollId, PayComponentId),

    CONSTRAINT CK_PayrollDetail_CalculationType
        CHECK (CalculationType IN ('FIXED','PERCENTAGE','FORMULA')),

    CONSTRAINT CK_PayrollDetail_Quantity
        CHECK (Quantity IS NULL OR Quantity >= 0),

    CONSTRAINT CK_PayrollDetail_Rate
        CHECK (Rate IS NULL OR Rate >= 0),

    CONSTRAINT CK_PayrollDetail_Percentage
        CHECK (Percentage IS NULL OR Percentage >= 0),

    CONSTRAINT CK_PayrollDetail_Amount
        CHECK (Amount >= 0)
);
GO