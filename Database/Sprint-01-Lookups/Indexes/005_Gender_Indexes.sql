IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_Gender_Code' AND object_id=OBJECT_ID('lookup.Gender'))
CREATE UNIQUE INDEX IX_Gender_Code ON lookup.Gender(GenderCode);
GO
