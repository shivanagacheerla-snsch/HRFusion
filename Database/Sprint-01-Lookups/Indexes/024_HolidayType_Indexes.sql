CREATE NONCLUSTERED INDEX IX_HolidayType_Name
ON lookup.HolidayType(HolidayTypeName);
GO

CREATE NONCLUSTERED INDEX IX_HolidayType_IsActive
ON lookup.HolidayType(IsActive);
GO

CREATE NONCLUSTERED INDEX IX_HolidayType_DisplayOrder
ON lookup.HolidayType(DisplayOrder);
GO