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

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'IT','Information Technology'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='IT');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'HR','Human Resources'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='HR');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'FIN','Finance'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='FIN');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'ACC','Accounts'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='ACC');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'OPS','Operations'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='OPS');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'SAL','Sales'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='SAL');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'MKT','Marketing'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='MKT');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'CS','Customer Service'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='CS');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'ADM','Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='ADM');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'LEG','Legal'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='LEG');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'AUD','Internal Audit'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='AUD');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'RISK','Risk & Compliance'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='RISK');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'PMO','Project Management Office'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='PMO');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'DATA','Data & Analytics'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='DATA');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'DT','Digital Transformation'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='DT');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'INF','Infrastructure'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='INF');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'SEC','Information Security'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='SEC');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'APP','Application Development'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='APP');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'DBA','Database Administration'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='DBA');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'NET','Network Operations'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='NET');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'QA','Quality Assurance'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='QA');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'PROC','Procurement'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='PROC');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'FAC','Facilities'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='FAC');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'LND','Learning & Development'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='LND');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'TA','Talent Acquisition'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='TA');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'BEN','Compensation & Benefits'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='BEN');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'ER','Employee Relations'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='ER');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'CLAIM','Claims'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='CLAIM');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'UW','Underwriting'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='UW');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'MED','Medical Management'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='MED');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'PN','Provider Network'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='PN');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'ACT','Actuarial'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='ACT');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'RE','Reinsurance'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='RE');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'TRS','Treasury'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='TRS');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'INV','Investments'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='INV');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'CORP','Corporate Services'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='CORP');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'BE','Business Excellence'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='BE');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'CRM','Customer Relationship Management'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='CRM');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'PR','Corporate Communications'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='PR');

INSERT INTO org.BusinessUnit (CompanyId,BusinessUnitCode,BusinessUnitName)
SELECT @CompanyId,'SUP','IT Support'
WHERE NOT EXISTS (SELECT 1 FROM org.BusinessUnit WHERE CompanyId=@CompanyId AND BusinessUnitCode='SUP');