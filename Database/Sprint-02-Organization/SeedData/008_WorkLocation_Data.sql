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

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'HO','Head Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='HO');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'HYD','Hyderabad Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='HYD');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'BLR','Bangalore Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='BLR');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'CHE','Chennai Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='CHE');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'MUM','Mumbai Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='MUM');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'DEL','New Delhi Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='DEL');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'PUN','Pune Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='PUN');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'KOL','Kolkata Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='KOL');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'AHM','Ahmedabad Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='AHM');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'COK','Kochi Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='COK');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'VIZ','Visakhapatnam Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='VIZ');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'RIY','Riyadh Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='RIY');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'JED','Jeddah Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='JED');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'DMM','Dammam Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='DMM');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'MKK','Makkah Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='MKK');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'MED','Madinah Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='MED');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'ABH','Abha Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='ABH');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'TAB','Tabuk Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='TAB');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'JUB','Jubail Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='JUB');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'YAN','Yanbu Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='YAN');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'HOF','Al Hofuf Office'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='HOF');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'REM','Remote'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='REM');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'WFH','Work From Home'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='WFH');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'ONS','Onsite Client Location'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='ONS');

INSERT INTO org.WorkLocation (CompanyId,WorkLocationCode,WorkLocationName)
SELECT @CompanyId,'HYB','Hybrid'
WHERE NOT EXISTS (SELECT 1 FROM org.WorkLocation WHERE CompanyId=@CompanyId AND WorkLocationCode='HYB');