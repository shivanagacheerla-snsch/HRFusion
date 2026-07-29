IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeSalary_EmployeeId')
CREATE INDEX IX_EmployeeSalary_EmployeeId
ON hr.EmployeeSalary(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeSalary_EffectiveFrom')
CREATE INDEX IX_EmployeeSalary_EffectiveFrom
ON hr.EmployeeSalary(EffectiveFrom);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeSalary_CurrencyId')
CREATE INDEX IX_EmployeeSalary_CurrencyId
ON hr.EmployeeSalary(CurrencyId);
GO