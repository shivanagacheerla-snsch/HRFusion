SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/*==============================================================
  Shift
==============================================================*/

ALTER TABLE attendance.Shift
ADD CONSTRAINT FK_Shift_ShiftType
FOREIGN KEY (ShiftTypeId)
REFERENCES lookup.ShiftType(ShiftTypeId);
GO


/*==============================================================
  Holiday
==============================================================*/

ALTER TABLE attendance.Holiday
ADD CONSTRAINT FK_Holiday_Company
FOREIGN KEY (CompanyId)
REFERENCES org.Company(CompanyId);
GO

ALTER TABLE attendance.Holiday
ADD CONSTRAINT FK_Holiday_HolidayType
FOREIGN KEY (HolidayTypeId)
REFERENCES lookup.HolidayType(HolidayTypeId);
GO


/*==============================================================
  Weekend
==============================================================*/

ALTER TABLE attendance.Weekend
ADD CONSTRAINT FK_Weekend_Company
FOREIGN KEY (CompanyId)
REFERENCES org.Company(CompanyId);
GO


/*==============================================================
  Shift Assignment
==============================================================*/

ALTER TABLE attendance.ShiftAssignment
ADD CONSTRAINT FK_ShiftAssignment_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE attendance.ShiftAssignment
ADD CONSTRAINT FK_ShiftAssignment_Shift
FOREIGN KEY (ShiftId)
REFERENCES attendance.Shift(ShiftId);
GO


/*==============================================================
  Attendance
==============================================================*/

ALTER TABLE attendance.Attendance
ADD CONSTRAINT FK_Attendance_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE attendance.Attendance
ADD CONSTRAINT FK_Attendance_Shift
FOREIGN KEY (ShiftId)
REFERENCES attendance.Shift(ShiftId);
GO

ALTER TABLE attendance.Attendance
ADD CONSTRAINT FK_Attendance_AttendanceStatus
FOREIGN KEY (AttendanceStatusId)
REFERENCES lookup.AttendanceStatus(AttendanceStatusId);
GO


/*==============================================================
  Attendance Log
==============================================================*/

ALTER TABLE attendance.AttendanceLog
ADD CONSTRAINT FK_AttendanceLog_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO


/*==============================================================
  Attendance Adjustment
==============================================================*/

ALTER TABLE attendance.AttendanceAdjustment
ADD CONSTRAINT FK_AttendanceAdjustment_Attendance
FOREIGN KEY (AttendanceId)
REFERENCES attendance.Attendance(AttendanceId);
GO

ALTER TABLE attendance.AttendanceAdjustment
ADD CONSTRAINT FK_AttendanceAdjustment_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE attendance.AttendanceAdjustment
ADD CONSTRAINT FK_AttendanceAdjustment_AdjustmentReason
FOREIGN KEY (AdjustmentReasonId)
REFERENCES lookup.AttendanceAdjustmentReason(AttendanceAdjustmentReasonId);
GO