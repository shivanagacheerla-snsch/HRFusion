IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Relationship_IsActive')
CREATE INDEX IX_Relationship_IsActive
ON lookup.Relationship(IsActive);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Relationship_DisplayOrder')
CREATE INDEX IX_Relationship_DisplayOrder
ON lookup.Relationship(DisplayOrder);
GO