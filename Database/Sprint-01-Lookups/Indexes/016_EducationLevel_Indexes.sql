IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EducationLevel_IsActive')
CREATE INDEX IX_EducationLevel_IsActive
ON lookup.EducationLevel(IsActive);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_EducationLevel_DisplayOrder')
CREATE INDEX IX_EducationLevel_DisplayOrder
ON lookup.EducationLevel(DisplayOrder);
GO