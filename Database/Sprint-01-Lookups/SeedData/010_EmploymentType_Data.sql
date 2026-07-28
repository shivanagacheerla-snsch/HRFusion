SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentType WHERE EmploymentTypeCode='PER')
INSERT INTO lookup.EmploymentType(EmploymentTypeCode,EmploymentTypeName,DisplayOrder,IsActive) VALUES('PER',N'Permanent',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentType WHERE EmploymentTypeCode='CON')
INSERT INTO lookup.EmploymentType(EmploymentTypeCode,EmploymentTypeName,DisplayOrder,IsActive) VALUES('CON',N'Contract',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentType WHERE EmploymentTypeCode='TMP')
INSERT INTO lookup.EmploymentType(EmploymentTypeCode,EmploymentTypeName,DisplayOrder,IsActive) VALUES('TMP',N'Temporary',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentType WHERE EmploymentTypeCode='INT')
INSERT INTO lookup.EmploymentType(EmploymentTypeCode,EmploymentTypeName,DisplayOrder,IsActive) VALUES('INT',N'Intern',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentType WHERE EmploymentTypeCode='CNS')
INSERT INTO lookup.EmploymentType(EmploymentTypeCode,EmploymentTypeName,DisplayOrder,IsActive) VALUES('CNS',N'Consultant',5,1);
GO
