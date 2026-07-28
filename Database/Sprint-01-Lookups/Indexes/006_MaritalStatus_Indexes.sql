IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_MaritalStatus_Code' AND object_id=OBJECT_ID('lookup.MaritalStatus'))
CREATE UNIQUE INDEX IX_MaritalStatus_Code ON lookup.MaritalStatus(MaritalStatusCode);
GO
