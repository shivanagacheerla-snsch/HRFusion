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

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'HO','Head Office'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='HO');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'HYD','Hyderabad'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='HYD');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'BLR','Bangalore'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='BLR');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'CHE','Chennai'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='CHE');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'MUM','Mumbai'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='MUM');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'DEL','New Delhi'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='DEL');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'PUN','Pune'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='PUN');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'KOL','Kolkata'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='KOL');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'AHM','Ahmedabad'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='AHM');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'JAI','Jaipur'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='JAI');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'LKO','Lucknow'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='LKO');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'COK','Kochi'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='COK');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'VIZ','Visakhapatnam'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='VIZ');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'RIY','Riyadh'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='RIY');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'JED','Jeddah'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='JED');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'DMM','Dammam'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='DMM');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'MKK','Makkah'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='MKK');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'MED','Madinah'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='MED');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'ABH','Abha'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='ABH');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'TAB','Tabuk'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='TAB');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'HOF','Al Hofuf'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='HOF');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'YAN','Yanbu'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='YAN');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'JUB','Jubail'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='JUB');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'HAI','Hail'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='HAI');

INSERT INTO org.Branch (CompanyId,BranchCode,BranchName)
SELECT @CompanyId,'KHM','Khamis Mushait'
WHERE NOT EXISTS (SELECT 1 FROM org.Branch WHERE CompanyId=@CompanyId AND BranchCode='KHM');