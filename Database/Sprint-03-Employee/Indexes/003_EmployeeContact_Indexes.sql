IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeContact_EmployeeId')
CREATE INDEX IX_EmployeeContact_EmployeeId
ON hr.EmployeeContact(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeContact_ContactTypeId')
CREATE INDEX IX_EmployeeContact_ContactTypeId
ON hr.EmployeeContact(ContactTypeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeContact_IsPrimary')
CREATE INDEX IX_EmployeeContact_IsPrimary
ON hr.EmployeeContact(IsPrimary);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeContact_IsActive')
CREATE INDEX IX_EmployeeContact_IsActive
ON hr.EmployeeContact(IsActive);
GO