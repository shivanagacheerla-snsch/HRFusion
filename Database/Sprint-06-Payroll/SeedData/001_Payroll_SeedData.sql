SET NOCOUNT ON;
GO

/*==============================================================
  PAY COMPONENT
==============================================================*/

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='BASIC')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('BASIC','Basic Salary','EARNING','FIXED',1,1,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='HRA')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('HRA','House Rent Allowance','EARNING','FIXED',1,2,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='CONV')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('CONV','Conveyance Allowance','EARNING','FIXED',1,3,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='MED')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('MED','Medical Allowance','EARNING','FIXED',1,4,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='BONUS')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('BONUS','Bonus','EARNING','FIXED',1,5,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='OT')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('OT','Overtime','EARNING','FORMULA',1,6,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='PF')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('PF','Provident Fund','DEDUCTION','PERCENTAGE',0,7,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='PT')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('PT','Professional Tax','DEDUCTION','FIXED',0,8,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='IT')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('IT','Income Tax','DEDUCTION','FORMULA',0,9,1,'SYSTEM');
GO

IF NOT EXISTS (SELECT 1 FROM payroll.PayComponent WHERE ComponentCode='LOAN')
INSERT INTO payroll.PayComponent
(
    ComponentCode,
    ComponentName,
    ComponentType,
    CalculationType,
    IsTaxable,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('LOAN','Loan Recovery','DEDUCTION','FIXED',0,10,1,'SYSTEM');
GO


/*==============================================================
  DEFAULT SALARY STRUCTURE
==============================================================*/

IF NOT EXISTS
(
    SELECT 1
    FROM payroll.SalaryStructure
    WHERE StructureCode='DEFAULT'
)
BEGIN

INSERT INTO payroll.SalaryStructure
(
    StructureCode,
    StructureName,
    Description,
    EffectiveFrom,
    IsDefault,
    IsActive,
    CreatedBy
)
VALUES
(
    'DEFAULT',
    'Default Salary Structure',
    'Default Salary Structure',
    '2027-01-01',
    1,
    1,
    'SYSTEM'
);

END
GO


/*==============================================================
  DEFAULT SALARY STRUCTURE DETAILS
==============================================================*/

DECLARE @SalaryStructureId INT;

SELECT @SalaryStructureId = SalaryStructureId
FROM payroll.SalaryStructure
WHERE StructureCode='DEFAULT';

IF @SalaryStructureId IS NOT NULL
BEGIN

    INSERT INTO payroll.SalaryStructureDetail
    (
        SalaryStructureId,
        PayComponentId,
        CalculationType,
        Amount,
        Percentage,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    SELECT
        @SalaryStructureId,
        PayComponentId,
        CalculationType,

        CASE ComponentCode
            WHEN 'BASIC' THEN 30000
            WHEN 'HRA'   THEN 15000
            WHEN 'CONV'  THEN 2000
            WHEN 'MED'   THEN 2000
            ELSE NULL
        END,

        CASE ComponentCode
            WHEN 'PF' THEN 12
            ELSE NULL
        END,

        DisplayOrder,
        1,
        'SYSTEM'
    FROM payroll.PayComponent pc
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM payroll.SalaryStructureDetail s
        WHERE s.SalaryStructureId=@SalaryStructureId
        AND s.PayComponentId=pc.PayComponentId
    );

END
GO