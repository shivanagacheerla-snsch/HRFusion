SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_AttendanceReport
(
    @EmployeeId INT = NULL,
    @ShiftId INT = NULL,
    @AttendanceStatusId INT = NULL,
    @FromDate DATE = NULL,
    @ToDate DATE = NULL,
    @IsManualEntry BIT = NULL,
    @IsActive BIT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        AttendanceId,
        EmployeeId,
        EmployeeCode,
        EmployeeName,
        AttendanceDate,
        ShiftId,
        ShiftCode,
        ShiftName,
        AttendanceStatusId,
        AttendanceStatusName,
        CheckInTime,
        CheckOutTime,
        TotalWorkingHours,
        LateMinutes,
        EarlyOutMinutes,
        OvertimeMinutes,
        IsManualEntry,
        AttendanceSource,
        Remarks,
        IsActive,
        CreatedDate
    FROM reporting.vwAttendanceSummary
    WHERE
        (@EmployeeId IS NULL OR EmployeeId = @EmployeeId)
        AND (@ShiftId IS NULL OR ShiftId = @ShiftId)
        AND (@AttendanceStatusId IS NULL OR AttendanceStatusId = @AttendanceStatusId)
        AND (@FromDate IS NULL OR AttendanceDate >= @FromDate)
        AND (@ToDate IS NULL OR AttendanceDate <= @ToDate)
        AND (@IsManualEntry IS NULL OR IsManualEntry = @IsManualEntry)
        AND (@IsActive IS NULL OR IsActive = @IsActive)
    ORDER BY
        AttendanceDate DESC,
        EmployeeCode ASC;
END;
GO