SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='A+')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('A+',N'A+',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='A-')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('A-',N'A-',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='B+')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('B+',N'B+',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='B-')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('B-',N'B-',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='AB+')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('AB+',N'AB+',5,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='AB-')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('AB-',N'AB-',6,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='O+')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('O+',N'O+',7,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.BloodGroup WHERE BloodGroupCode='O-')
INSERT INTO lookup.BloodGroup(BloodGroupCode,BloodGroupName,DisplayOrder,IsActive) VALUES('O-',N'O-',8,1);
GO
