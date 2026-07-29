CREATE NONCLUSTERED INDEX IX_AttendanceStatus_Name
ON lookup.AttendanceStatus(AttendanceStatusName);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceStatus_IsActive
ON lookup.AttendanceStatus(IsActive);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceStatus_DisplayOrder
ON lookup.AttendanceStatus(DisplayOrder);
GO