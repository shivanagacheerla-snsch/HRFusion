IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEmergencyContact_EmployeeId')
CREATE INDEX IX_EmployeeEmergencyContact_EmployeeId
ON hr.EmployeeEmergencyContact(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEmergencyContact_RelationshipId')
CREATE INDEX IX_EmployeeEmergencyContact_RelationshipId
ON hr.EmployeeEmergencyContact(RelationshipId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEmergencyContact_IsPrimary')
CREATE INDEX IX_EmployeeEmergencyContact_IsPrimary
ON hr.EmployeeEmergencyContact(IsPrimary);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeEmergencyContact_IsActive')
CREATE INDEX IX_EmployeeEmergencyContact_IsActive
ON hr.EmployeeEmergencyContact(IsActive);
GO