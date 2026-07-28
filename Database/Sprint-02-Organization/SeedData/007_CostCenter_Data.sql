SET NOCOUNT ON;

DECLARE @CompanyId INT;

SELECT TOP (1)
       @CompanyId = CompanyId
FROM org.Company
ORDER BY CompanyId;

IF @CompanyId IS NULL
BEGIN
    RAISERROR('No Company found in org.Company.',16,1);
    RETURN;
END;

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC001','Corporate Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC001');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC002','Human Resources'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC002');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC003','Finance'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC003');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC004','Accounts'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC004');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC005','Payroll'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC005');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC006','Information Technology'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC006');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC007','Software Development'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC007');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC008','Infrastructure'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC008');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC009','Database Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC009');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC010','Network Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC010');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC011','Information Security'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC011');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC012','Operations'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC012');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC013','Procurement'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC013');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC014','Inventory'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC014');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC015','Sales'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC015');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC016','Marketing'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC016');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC017','Customer Service'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC017');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC018','Claims'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC018');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC019','Underwriting'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC019');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC020','Medical Management'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC020');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC021','Provider Network'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC021');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC022','Actuarial'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC022');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC023','Reinsurance'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC023');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC024','Risk & Compliance'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC024');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC025','Internal Audit'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC025');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC026','Legal'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC026');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC027','Corporate Communications'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC027');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC028','Business Excellence'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC028');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC029','Learning & Development'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC029');

INSERT INTO org.CostCenter (CompanyId,CostCenterCode,CostCenterName)
SELECT @CompanyId,'CC030','Facilities Management'
WHERE NOT EXISTS (SELECT 1 FROM org.CostCenter WHERE CompanyId=@CompanyId AND CostCenterCode='CC030');