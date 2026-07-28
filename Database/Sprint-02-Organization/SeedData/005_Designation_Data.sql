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

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CHAIR','Chairman'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CHAIR');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CEO','Chief Executive Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CEO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'COO','Chief Operating Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='COO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CFO','Chief Financial Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CFO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CIO','Chief Information Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CIO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CTO','Chief Technology Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CTO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'DIR','Director'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='DIR');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'GM','General Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='GM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'DGM','Deputy General Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='DGM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'MGR','Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='MGR');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'AMGR','Assistant Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='AMGR');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'TL','Team Lead'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='TL');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'SUP','Supervisor'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='SUP');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'SRSE','Senior Software Engineer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='SRSE');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'SE','Software Engineer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='SE');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'JSE','Junior Software Engineer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='JSE');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'ARCH','Solution Architect'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='ARCH');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'DBA','Database Administrator'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='DBA');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'NETENG','Network Engineer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='NETENG');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'SYSADM','System Administrator'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='SYSADM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'HRM','HR Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='HRM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'HREX','HR Executive'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='HREX');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'FINM','Finance Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='FINM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'ACCNT','Accountant'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='ACCNT');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CLAIMM','Claims Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CLAIMM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CLAIMO','Claims Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CLAIMO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'UWM','Underwriting Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='UWM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'UWO','Underwriting Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='UWO');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CSM','Customer Service Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CSM');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'CSR','Customer Service Representative'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='CSR');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'SALEXE','Sales Executive'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='SALEXE');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'MKTEX','Marketing Executive'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='MKTEX');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'RECP','Receptionist'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='RECP');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'OFFASST','Office Assistant'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='OFFASST');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'DRIVER','Driver'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='DRIVER');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'SECGUARD','Security Guard'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='SECGUARD');

INSERT INTO org.Designation (CompanyId,DesignationCode,DesignationName)
SELECT @CompanyId,'OFFBOY','Office Boy'
WHERE NOT EXISTS (SELECT 1 FROM org.Designation WHERE CompanyId=@CompanyId AND DesignationCode='OFFBOY');