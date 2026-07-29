IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeSkill_EmployeeId')
CREATE INDEX IX_EmployeeSkill_EmployeeId
ON hr.EmployeeSkill(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeSkill_SkillLevelId')
CREATE INDEX IX_EmployeeSkill_SkillLevelId
ON hr.EmployeeSkill(SkillLevelId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeSkill_IsActive')
CREATE INDEX IX_EmployeeSkill_IsActive
ON hr.EmployeeSkill(IsActive);
GO