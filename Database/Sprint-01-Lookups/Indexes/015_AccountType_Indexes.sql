IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_AccountType_IsActive')
CREATE INDEX IX_AccountType_IsActive
ON lookup.AccountType(IsActive);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_AccountType_DisplayOrder')
CREATE INDEX IX_AccountType_DisplayOrder
ON lookup.AccountType(DisplayOrder);
GO