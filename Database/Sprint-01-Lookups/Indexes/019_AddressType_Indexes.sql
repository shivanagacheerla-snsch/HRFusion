IF NOT EXISTS (SELECT 1
               FROM sys.indexes
               WHERE name = 'IX_AddressType_IsActive')
CREATE INDEX IX_AddressType_IsActive
ON lookup.AddressType(IsActive);
GO

IF NOT EXISTS (SELECT 1
               FROM sys.indexes
               WHERE name = 'IX_AddressType_DisplayOrder')
CREATE INDEX IX_AddressType_DisplayOrder
ON lookup.AddressType(DisplayOrder);
GO