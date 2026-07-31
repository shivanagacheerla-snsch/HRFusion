SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_EmployeeReport
(
    @EmployeeId INT = NULL,
    @CompanyId INT = NULL,
    @DepartmentId INT = NULL,
    @DesignationId INT = NULL,
    @EmploymentStatusId INT = NULL,
    @GenderId INT = NULL,
    @FromJoiningDate DATE = NULL,
    @ToJoiningDate DATE = NULL,
    @IsActive BIT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        EmployeeId,
        EmployeeCode,
        EmployeeName,
        GenderId,
        GenderName,
        MaritalStatusId,
        MaritalStatusName,
        DateOfBirth,
        MobileNumber,
        EmailAddress,
        CompanyId,
        CompanyName,
        DepartmentId,
        DepartmentName,
        DesignationId,
        DesignationName,
        EmploymentStatusId,
        EmploymentStatusName,
        JoiningDate,
        IsActive,
        CreatedDate
    FROM reporting.vwEmployeeMaster
    WHERE
        (@EmployeeId IS NULL OR EmployeeId = @EmployeeId)
        AND (@CompanyId IS NULL OR CompanyId = @CompanyId)
        AND (@DepartmentId IS NULL OR DepartmentId = @DepartmentId)
        AND (@DesignationId IS NULL OR DesignationId = @DesignationId)
        AND (@EmploymentStatusId IS NULL OR EmploymentStatusId = @EmploymentStatusId)
        AND (@GenderId IS NULL OR GenderId = @GenderId)
        AND (@FromJoiningDate IS NULL OR JoiningDate >= @FromJoiningDate)
        AND (@ToJoiningDate IS NULL OR JoiningDate <= @ToJoiningDate)
        AND (@IsActive IS NULL OR IsActive = @IsActive)
    ORDER BY
        EmployeeCode;
END;
GO