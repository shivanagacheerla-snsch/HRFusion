IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_Nationality_Code' AND object_id=OBJECT_ID('lookup.Nationality'))
CREATE UNIQUE INDEX IX_Nationality_Code ON lookup.Nationality(NationalityCode);
GO
