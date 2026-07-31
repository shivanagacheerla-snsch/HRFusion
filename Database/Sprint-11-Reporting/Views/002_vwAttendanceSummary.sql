SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE VIEW reporting.vwAttendanceSummary
AS

SELECT

    A.AttendanceId,

    E.EmployeeId,
    E.EmployeeCode,

    CONCAT(
        E.FirstName,
        CASE
            WHEN ISNULL(E.MiddleName, '') = '' THEN ''
            ELSE ' ' + E.MiddleName
        END,
        ' ' + E.LastName
    ) AS EmployeeName,

    A.AttendanceDate,

    A.ShiftId,
    S.ShiftCode,
    S.ShiftName,

    A.AttendanceStatusId,
    ATS.AttendanceStatusName,

    A.CheckInTime,
    A.CheckOutTime,

    A.TotalWorkingHours,
    A.LateMinutes,
    A.EarlyOutMinutes,
    A.OvertimeMinutes,

    A.IsManualEntry,
    A.AttendanceSource,
    A.Remarks,

    A.IsActive,
    A.CreatedDate

FROM attendance.Attendance A

INNER JOIN hr.Employee E
    ON A.EmployeeId = E.EmployeeId

INNER JOIN attendance.Shift S
    ON A.ShiftId = S.ShiftId

INNER JOIN lookup.AttendanceStatus ATS
    ON A.AttendanceStatusId = ATS.AttendanceStatusId;
GO