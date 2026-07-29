IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeExperience_EmployeeId')
CREATE INDEX IX_EmployeeExperience_EmployeeId
ON hr.EmployeeExperience(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeExperience_IsActive')
CREATE INDEX IX_EmployeeExperience_IsActive
ON hr.EmployeeExperience(IsActive);
GO