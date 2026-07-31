SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_LeaveReport
(
    @EmployeeId INT = NULL,
    @LeaveTypeId INT = NULL,
    @LeaveYear INT = NULL,
    @IsActive BIT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        LeaveBalanceId,
        EmployeeId,
        EmployeeCode,
        EmployeeName,
        LeavePolicyId,
        LeaveTypeId,
        LeaveTypeCode,
        LeaveTypeName,
        LeaveYear,
        OpeningBalance,
        EarnedLeave,
        CarryForwardLeave,
        AvailedLeave,
        EncashedLeave,
        CurrentBalance,
        LastUpdatedDate,
        Remarks,
        IsActive,
        CreatedDate
    FROM reporting.vwLeaveBalance
    WHERE
        (@EmployeeId IS NULL OR EmployeeId = @EmployeeId)
        AND (@LeaveTypeId IS NULL OR LeaveTypeId = @LeaveTypeId)
        AND (@LeaveYear IS NULL OR LeaveYear = @LeaveYear)
        AND (@IsActive IS NULL OR IsActive = @IsActive)
    ORDER BY
        EmployeeCode,
        LeaveYear DESC,
        LeaveTypeName;
END;
GO