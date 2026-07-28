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

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'ADMIN','Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='ADMIN');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'HR','Human Resources'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='HR');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'FIN','Finance'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='FIN');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'ACC','Accounts'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='ACC');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'IT','Information Technology'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='IT');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'DEV','Software Development'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='DEV');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'QA','Quality Assurance'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='QA');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'DBA','Database Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='DBA');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'NET','Network Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='NET');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'SEC','Information Security'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='SEC');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'OPS','Operations'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='OPS');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'PROC','Procurement'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='PROC');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'INV','Inventory'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='INV');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'STORE','Stores'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='STORE');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'SALES','Sales'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='SALES');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'MKT','Marketing'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='MKT');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'CRM','Customer Relationship Management'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='CRM');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'CS','Customer Service'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='CS');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'CALL','Call Center'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='CALL');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'CLAIM','Claims'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='CLAIM');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'UW','Underwriting'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='UW');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'MED','Medical Management'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='MED');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'PN','Provider Network'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='PN');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'ACT','Actuarial'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='ACT');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'REINS','Reinsurance'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='REINS');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'LEGAL','Legal'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='LEGAL');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'AUDIT','Internal Audit'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='AUDIT');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'RISK','Risk & Compliance'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='RISK');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'PMO','Project Management Office'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='PMO');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'LND','Learning & Development'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='LND');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'TA','Talent Acquisition'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='TA');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'PAY','Payroll'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='PAY');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'COMP','Compensation & Benefits'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='COMP');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'FAC','Facilities Management'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='FAC');

INSERT INTO org.Department (CompanyId,DepartmentCode,DepartmentName)
SELECT @CompanyId,'ADMINSUP','Administrative Support'
WHERE NOT EXISTS (SELECT 1 FROM org.Department WHERE CompanyId=@CompanyId AND DepartmentCode='ADMINSUP');