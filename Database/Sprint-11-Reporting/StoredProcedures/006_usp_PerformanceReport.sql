SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_PerformanceReport
(
    @EmployeeId INT = NULL,
    @ReviewerId INT = NULL,
    @DepartmentId INT = NULL,
    @DesignationId INT = NULL,
    @ReviewYear INT = NULL,
    @ReviewPeriod VARCHAR(50) = NULL,
    @ReviewStatus VARCHAR(50) = NULL,
    @MinimumRating DECIMAL(5,2) = NULL,
    @MaximumRating DECIMAL(5,2) = NULL,
    @IsActive BIT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        PerformanceReviewId,
        EmployeeId,
        EmployeeCode,
        EmployeeName,
        ReviewerId,
        ReviewerName,
        DepartmentId,
        DepartmentName,
        DesignationId,
        DesignationName,
        ReviewYear,
        ReviewPeriod,
        ReviewStartDate,
        ReviewEndDate,
        ReviewDate,
        OverallRating,
        ReviewStatus,
        EmployeeComments,
        ReviewerComments,
        Remarks,
        IsActive,
        CreatedDate
    FROM reporting.vwPerformanceSummary
    WHERE
        (@EmployeeId IS NULL OR EmployeeId = @EmployeeId)
        AND (@ReviewerId IS NULL OR ReviewerId = @ReviewerId)
        AND (@DepartmentId IS NULL OR DepartmentId = @DepartmentId)
        AND (@DesignationId IS NULL OR DesignationId = @DesignationId)
        AND (@ReviewYear IS NULL OR ReviewYear = @ReviewYear)
        AND (@ReviewPeriod IS NULL OR ReviewPeriod = @ReviewPeriod)
        AND (@ReviewStatus IS NULL OR ReviewStatus = @ReviewStatus)
        AND (@MinimumRating IS NULL OR OverallRating >= @MinimumRating)
        AND (@MaximumRating IS NULL OR OverallRating <= @MaximumRating)
        AND (@IsActive IS NULL OR IsActive = @IsActive)
    ORDER BY
        ReviewYear DESC,
        ReviewDate DESC,
        EmployeeCode;
END;
GO