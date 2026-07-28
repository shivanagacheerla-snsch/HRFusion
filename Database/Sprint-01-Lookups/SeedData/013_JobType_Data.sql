SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.JobType WHERE JobTypeCode='FT')
INSERT INTO lookup.JobType(JobTypeCode,JobTypeName,DisplayOrder,IsActive) VALUES('FT',N'Full-Time',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.JobType WHERE JobTypeCode='PT')
INSERT INTO lookup.JobType(JobTypeCode,JobTypeName,DisplayOrder,IsActive) VALUES('PT',N'Part-Time',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.JobType WHERE JobTypeCode='REM')
INSERT INTO lookup.JobType(JobTypeCode,JobTypeName,DisplayOrder,IsActive) VALUES('REM',N'Remote',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.JobType WHERE JobTypeCode='HYB')
INSERT INTO lookup.JobType(JobTypeCode,JobTypeName,DisplayOrder,IsActive) VALUES('HYB',N'Hybrid',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.JobType WHERE JobTypeCode='ONS')
INSERT INTO lookup.JobType(JobTypeCode,JobTypeName,DisplayOrder,IsActive) VALUES('ONS',N'Onsite',5,1);
GO
