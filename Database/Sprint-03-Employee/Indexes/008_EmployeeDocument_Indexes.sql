IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDocument_EmployeeId')
CREATE INDEX IX_EmployeeDocument_EmployeeId
ON hr.EmployeeDocument(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDocument_DocumentTypeId')
CREATE INDEX IX_EmployeeDocument_DocumentTypeId
ON hr.EmployeeDocument(DocumentTypeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDocument_ExpiryDate')
CREATE INDEX IX_EmployeeDocument_ExpiryDate
ON hr.EmployeeDocument(ExpiryDate);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDocument_IsActive')
CREATE INDEX IX_EmployeeDocument_IsActive
ON hr.EmployeeDocument(IsActive);
GO