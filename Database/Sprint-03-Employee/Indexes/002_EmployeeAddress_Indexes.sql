IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_EmployeeId')
CREATE INDEX IX_EmployeeAddress_EmployeeId
ON hr.EmployeeAddress(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_AddressTypeId')
CREATE INDEX IX_EmployeeAddress_AddressTypeId
ON hr.EmployeeAddress(AddressTypeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_CityId')
CREATE INDEX IX_EmployeeAddress_CityId
ON hr.EmployeeAddress(CityId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_StateId')
CREATE INDEX IX_EmployeeAddress_StateId
ON hr.EmployeeAddress(StateId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_CountryId')
CREATE INDEX IX_EmployeeAddress_CountryId
ON hr.EmployeeAddress(CountryId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_IsPrimary')
CREATE INDEX IX_EmployeeAddress_IsPrimary
ON hr.EmployeeAddress(IsPrimary);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EmployeeAddress_IsActive')
CREATE INDEX IX_EmployeeAddress_IsActive
ON hr.EmployeeAddress(IsActive);
GO