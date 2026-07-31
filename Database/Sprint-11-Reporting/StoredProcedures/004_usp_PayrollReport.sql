SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_PayrollReport
(
    @EmployeeId INT = NULL,
    @PayrollMonth INT = NULL,
    @PayrollYear INT = NULL,
    @PayrollStatus VARCHAR(50) = NULL,
    @FromProcessedDate DATE = NULL,
    @ToProcessedDate DATE = NULL,
    @IsActive BIT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        PayrollId,
        EmployeeId,
        EmployeeCode,
        EmployeeName,
        EmployeeSalaryId,
        PayrollMonth,
        PayrollYear,
        PayrollStartDate,
        PayrollEndDate,
        GrossSalary,
        TotalEarnings,
        TotalDeductions,
        NetSalary,
        PayrollStatus,
        ProcessedDate,
        PaidDate,
        PaymentReferenceNo,
        Remarks,
        IsActive,
        CreatedDate
    FROM reporting.vwPayrollRegister
    WHERE
        (@EmployeeId IS NULL OR EmployeeId = @EmployeeId)
        AND (@PayrollMonth IS NULL OR PayrollMonth = @PayrollMonth)
        AND (@PayrollYear IS NULL OR PayrollYear = @PayrollYear)
        AND (@PayrollStatus IS NULL OR PayrollStatus = @PayrollStatus)
        AND (@FromProcessedDate IS NULL OR ProcessedDate >= @FromProcessedDate)
        AND (@ToProcessedDate IS NULL OR ProcessedDate <= @ToProcessedDate)
        AND (@IsActive IS NULL OR IsActive = @IsActive)
    ORDER BY
        PayrollYear DESC,
        PayrollMonth DESC,
        EmployeeCode;
END;
GO