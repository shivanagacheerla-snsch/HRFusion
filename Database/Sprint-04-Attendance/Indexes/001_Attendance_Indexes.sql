SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/*==============================================================
  Shift
==============================================================*/

CREATE NONCLUSTERED INDEX IX_Shift_ShiftCode
ON attendance.Shift (ShiftCode);
GO

CREATE NONCLUSTERED INDEX IX_Shift_ShiftName
ON attendance.Shift (ShiftName);
GO

CREATE NONCLUSTERED INDEX IX_Shift_ShiftTypeId
ON attendance.Shift (ShiftTypeId);
GO

CREATE NONCLUSTERED INDEX IX_Shift_IsActive
ON attendance.Shift (IsActive);
GO


/*==============================================================
  Holiday
==============================================================*/

CREATE NONCLUSTERED INDEX IX_Holiday_CompanyId
ON attendance.Holiday (CompanyId);
GO

CREATE NONCLUSTERED INDEX IX_Holiday_HolidayDate
ON attendance.Holiday (HolidayDate);
GO

CREATE NONCLUSTERED INDEX IX_Holiday_HolidayTypeId
ON attendance.Holiday (HolidayTypeId);
GO

CREATE NONCLUSTERED INDEX IX_Holiday_IsActive
ON attendance.Holiday (IsActive);
GO


/*==============================================================
  Weekend
==============================================================*/

CREATE NONCLUSTERED INDEX IX_Weekend_CompanyId
ON attendance.Weekend (CompanyId);
GO

CREATE NONCLUSTERED INDEX IX_Weekend_WeekDayNumber
ON attendance.Weekend (WeekDayNumber);
GO

CREATE NONCLUSTERED INDEX IX_Weekend_IsActive
ON attendance.Weekend (IsActive);
GO


/*==============================================================
  Shift Assignment
==============================================================*/

CREATE NONCLUSTERED INDEX IX_ShiftAssignment_EmployeeId
ON attendance.ShiftAssignment (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_ShiftAssignment_ShiftId
ON attendance.ShiftAssignment (ShiftId);
GO

CREATE NONCLUSTERED INDEX IX_ShiftAssignment_EffectiveFrom
ON attendance.ShiftAssignment (EffectiveFrom);
GO

CREATE NONCLUSTERED INDEX IX_ShiftAssignment_IsActive
ON attendance.ShiftAssignment (IsActive);
GO


/*==============================================================
  Attendance
==============================================================*/

CREATE NONCLUSTERED INDEX IX_Attendance_EmployeeId
ON attendance.Attendance (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_Attendance_AttendanceDate
ON attendance.Attendance (AttendanceDate);
GO

CREATE NONCLUSTERED INDEX IX_Attendance_ShiftId
ON attendance.Attendance (ShiftId);
GO

CREATE NONCLUSTERED INDEX IX_Attendance_AttendanceStatusId
ON attendance.Attendance (AttendanceStatusId);
GO

CREATE NONCLUSTERED INDEX IX_Attendance_IsActive
ON attendance.Attendance (IsActive);
GO


/*==============================================================
  Attendance Log
==============================================================*/

CREATE NONCLUSTERED INDEX IX_AttendanceLog_EmployeeId
ON attendance.AttendanceLog (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceLog_AttendanceDate
ON attendance.AttendanceLog (AttendanceDate);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceLog_PunchDateTime
ON attendance.AttendanceLog (PunchDateTime);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceLog_PunchType
ON attendance.AttendanceLog (PunchType);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceLog_IsActive
ON attendance.AttendanceLog (IsActive);
GO


/*==============================================================
  Attendance Adjustment
==============================================================*/

CREATE NONCLUSTERED INDEX IX_AttendanceAdjustment_AttendanceId
ON attendance.AttendanceAdjustment (AttendanceId);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceAdjustment_EmployeeId
ON attendance.AttendanceAdjustment (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceAdjustment_AdjustmentDate
ON attendance.AttendanceAdjustment (AdjustmentDate);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceAdjustment_AdjustmentReasonId
ON attendance.AttendanceAdjustment (AdjustmentReasonId);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceAdjustment_IsApproved
ON attendance.AttendanceAdjustment (IsApproved);
GO

CREATE NONCLUSTERED INDEX IX_AttendanceAdjustment_IsActive
ON attendance.AttendanceAdjustment (IsActive);
GO