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

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G01','Trainee'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G01');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G02','Junior Executive'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G02');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G03','Executive'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G03');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G04','Senior Executive'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G04');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G05','Assistant Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G05');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G06','Deputy Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G06');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G07','Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G07');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G08','Senior Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G08');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G09','Assistant General Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G09');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G10','Deputy General Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G10');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G11','General Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G11');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G12','Senior General Manager'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G12');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G13','Assistant Vice President'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G13');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G14','Vice President'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G14');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G15','Senior Vice President'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G15');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G16','Executive Vice President'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G16');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G17','Director'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G17');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G18','Executive Director'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G18');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G19','Managing Director'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G19');

INSERT INTO org.Grade (CompanyId,GradeCode,GradeName)
SELECT @CompanyId,'G20','Chief Executive Officer'
WHERE NOT EXISTS (SELECT 1 FROM org.Grade WHERE CompanyId=@CompanyId AND GradeCode='G20');