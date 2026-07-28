SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='ACT')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('ACT',N'Active',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='PRO')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('PRO',N'Probation',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='NOT')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('NOT',N'Notice',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='SUS')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('SUS',N'Suspended',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='RES')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('RES',N'Resigned',5,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='TER')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('TER',N'Terminated',6,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmploymentStatus WHERE EmploymentStatusCode='RET')
INSERT INTO lookup.EmploymentStatus(EmploymentStatusCode,EmploymentStatusName,DisplayOrder,IsActive) VALUES('RET',N'Retired',7,1);
GO
