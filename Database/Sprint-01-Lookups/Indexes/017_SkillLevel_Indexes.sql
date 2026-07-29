IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_SkillLevel_IsActive')
CREATE INDEX IX_SkillLevel_IsActive
ON lookup.SkillLevel(IsActive);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_SkillLevel_DisplayOrder')
CREATE INDEX IX_SkillLevel_DisplayOrder
ON lookup.SkillLevel(DisplayOrder);
GO