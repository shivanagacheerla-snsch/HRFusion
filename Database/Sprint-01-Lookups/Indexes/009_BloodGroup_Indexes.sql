IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_BloodGroup_Code' AND object_id=OBJECT_ID('lookup.BloodGroup'))
CREATE UNIQUE INDEX IX_BloodGroup_Code ON lookup.BloodGroup(BloodGroupCode);
GO
