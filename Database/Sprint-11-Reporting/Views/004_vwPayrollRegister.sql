CREATE VIEW reporting.vwPayrollRegister
AS

SELECT

    P.PayrollId,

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

    P.EmployeeSalaryId,

    P.PayrollMonth,
    P.PayrollYear,
    P.PayrollStartDate,
    P.PayrollEndDate,

    P.GrossSalary,
    P.TotalEarnings,
    P.TotalDeductions,
    P.NetSalary,

    P.PayrollStatus,

    P.ProcessedDate,
    P.PaidDate,
    P.PaymentReferenceNo,

    P.Remarks,
    P.IsActive,
    P.CreatedDate

FROM payroll.Payroll P

INNER JOIN hr.Employee E
    ON P.EmployeeId = E.EmployeeId;
GO