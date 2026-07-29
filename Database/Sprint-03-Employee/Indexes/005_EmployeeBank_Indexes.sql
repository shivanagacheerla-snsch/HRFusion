IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeBank_EmployeeId')
CREATE INDEX IX_EmployeeBank_EmployeeId
ON hr.EmployeeBank(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeBank_AccountTypeId')
CREATE INDEX IX_EmployeeBank_AccountTypeId
ON hr.EmployeeBank(AccountTypeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeBank_IsPrimary')
CREATE INDEX IX_EmployeeBank_IsPrimary
ON hr.EmployeeBank(IsPrimary);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeBank_IsActive')
CREATE INDEX IX_EmployeeBank_IsActive
ON hr.EmployeeBank(IsActive);
GO