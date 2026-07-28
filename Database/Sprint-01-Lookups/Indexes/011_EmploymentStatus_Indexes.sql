IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_EmploymentStatus_Code' AND object_id=OBJECT_ID('lookup.EmploymentStatus'))
CREATE UNIQUE INDEX IX_EmploymentStatus_Code ON lookup.EmploymentStatus(EmploymentStatusCode);
GO
