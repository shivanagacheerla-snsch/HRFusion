IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDependent_EmployeeId')
CREATE INDEX IX_EmployeeDependent_EmployeeId
ON hr.EmployeeDependent(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDependent_RelationshipId')
CREATE INDEX IX_EmployeeDependent_RelationshipId
ON hr.EmployeeDependent(RelationshipId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeDependent_IsNominee')
CREATE INDEX IX_EmployeeDependent_IsNominee
ON hr.EmployeeDependent(IsNominee);
GO