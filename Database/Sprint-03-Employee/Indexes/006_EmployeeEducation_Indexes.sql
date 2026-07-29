IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEducation_EmployeeId')
CREATE INDEX IX_EmployeeEducation_EmployeeId
ON hr.EmployeeEducation(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEducation_EducationLevelId')
CREATE INDEX IX_EmployeeEducation_EducationLevelId
ON hr.EmployeeEducation(EducationLevelId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEducation_IsActive')
CREATE INDEX IX_EmployeeEducation_IsActive
ON hr.EmployeeEducation(IsActive);
GO