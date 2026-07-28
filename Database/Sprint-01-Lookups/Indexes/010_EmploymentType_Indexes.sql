IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_EmploymentType_Code' AND object_id=OBJECT_ID('lookup.EmploymentType'))
CREATE UNIQUE INDEX IX_EmploymentType_Code ON lookup.EmploymentType(EmploymentTypeCode);
GO
