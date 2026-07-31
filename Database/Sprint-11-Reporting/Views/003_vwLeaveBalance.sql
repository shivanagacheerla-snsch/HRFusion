SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE VIEW reporting.vwLeaveBalance
AS

SELECT

    LB.LeaveBalanceId,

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

    LP.LeavePolicyId,
    LT.LeaveTypeId,
    LT.LeaveTypeCode,
    LT.LeaveTypeName,

    LB.LeaveYear,

    LB.OpeningBalance,
    LB.EarnedLeave,
    LB.CarryForwardLeave,
    LB.AvailedLeave,
    LB.EncashedLeave,
    LB.CurrentBalance,

    LB.LastUpdatedDate,
    LB.Remarks,
    LB.IsActive,
    LB.CreatedDate

FROM leave.LeaveBalance LB

INNER JOIN hr.Employee E
    ON LB.EmployeeId = E.EmployeeId

INNER JOIN leave.LeavePolicy LP
    ON LB.LeavePolicyId = LP.LeavePolicyId

INNER JOIN lookup.LeaveType LT
    ON LP.LeaveTypeId = LT.LeaveTypeId;
GO