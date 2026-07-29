CREATE NONCLUSTERED INDEX IX_ShiftType_Name
ON lookup.ShiftType(ShiftTypeName);
GO

CREATE NONCLUSTERED INDEX IX_ShiftType_IsActive
ON lookup.ShiftType(IsActive);
GO

CREATE NONCLUSTERED INDEX IX_ShiftType_DisplayOrder
ON lookup.ShiftType(DisplayOrder);
GO