IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_Religion_Code' AND object_id=OBJECT_ID('lookup.Religion'))
CREATE UNIQUE INDEX IX_Religion_Code ON lookup.Religion(ReligionCode);
GO
