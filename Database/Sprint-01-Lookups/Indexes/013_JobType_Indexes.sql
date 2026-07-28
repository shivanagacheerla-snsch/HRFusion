IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_JobType_Code' AND object_id=OBJECT_ID('lookup.JobType'))
CREATE UNIQUE INDEX IX_JobType_Code ON lookup.JobType(JobTypeCode);
GO
