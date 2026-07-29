SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.PayComponent
(
    PayComponentId          INT IDENTITY(1,1) NOT NULL,

    ComponentCode           VARCHAR(20) NOT NULL,

    ComponentName           VARCHAR(100) NOT NULL,

    ComponentType           VARCHAR(20) NOT NULL,

    CalculationType         VARCHAR(20) NOT NULL,

    IsTaxable               BIT NOT NULL DEFAULT(0),

    DisplayOrder            INT NOT NULL DEFAULT(1),

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_PayComponent
        PRIMARY KEY CLUSTERED (PayComponentId),

    CONSTRAINT UQ_PayComponent_ComponentCode
        UNIQUE (ComponentCode),

    CONSTRAINT UQ_PayComponent_ComponentName
        UNIQUE (ComponentName),

    CONSTRAINT CK_PayComponent_ComponentType
        CHECK (ComponentType IN ('EARNING','DEDUCTION')),

    CONSTRAINT CK_PayComponent_CalculationType
        CHECK (CalculationType IN ('FIXED','PERCENTAGE','FORMULA'))
);
GO