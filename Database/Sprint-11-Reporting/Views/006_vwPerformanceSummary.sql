SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE VIEW reporting.vwPerformanceSummary
AS

SELECT

    PR.PerformanceReviewId,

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

    PR.ReviewYear,
    PR.ReviewPeriod,

    PR.ReviewStartDate,
    PR.ReviewEndDate,

    PR.ReviewerId,

    CONCAT(
        R.FirstName,
        CASE
            WHEN ISNULL(R.MiddleName, '') = '' THEN ''
            ELSE ' ' + R.MiddleName
        END,
        ' ' + R.LastName
    ) AS ReviewerName,

    D.DepartmentName,
    DG.DesignationName,

    PR.ReviewDate,
    PR.OverallRating,
    PR.ReviewStatus,

    PR.EmployeeComments,
    PR.ReviewerComments,
    PR.Remarks,

    PR.IsActive,
    PR.CreatedDate

FROM performance.PerformanceReview PR

INNER JOIN hr.Employee E
    ON PR.EmployeeId = E.EmployeeId

LEFT JOIN hr.Employee R
    ON PR.ReviewerId = R.EmployeeId

INNER JOIN org.Department D
    ON E.DepartmentId = D.DepartmentId

INNER JOIN org.Designation DG
    ON E.DesignationId = DG.DesignationId;
GO