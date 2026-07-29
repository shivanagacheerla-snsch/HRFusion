IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeCertification_EmployeeId')
CREATE INDEX IX_EmployeeCertification_EmployeeId
ON hr.EmployeeCertification(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeCertification_ExpiryDate')
CREATE INDEX IX_EmployeeCertification_ExpiryDate
ON hr.EmployeeCertification(ExpiryDate);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeCertification_IsActive')
CREATE INDEX IX_EmployeeCertification_IsActive
ON hr.EmployeeCertification(IsActive);
GO