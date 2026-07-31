SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_DashboardSummary
AS
BEGIN
    SET NOCOUNT ON;

    SELECT

        -- Employee Statistics
        (SELECT COUNT(*) FROM hr.Employee WHERE IsActive = 1) AS TotalEmployees,

        (SELECT COUNT(*) FROM hr.Employee WHERE IsActive = 1
         AND EmploymentStatusId = 1) AS ActiveEmployees,

        (SELECT COUNT(*) FROM hr.Employee WHERE IsActive = 1
         AND EmploymentStatusId <> 1) AS InactiveEmployees,

        -- Attendance
        (SELECT COUNT(*)
         FROM attendance.Attendance
         WHERE AttendanceDate = CAST(GETDATE() AS DATE)
           AND IsActive = 1) AS TodayAttendance,

        (SELECT COUNT(*)
         FROM attendance.Attendance
         WHERE AttendanceDate = CAST(GETDATE() AS DATE)
           AND AttendanceStatusId = 1
           AND IsActive = 1) AS PresentEmployees,

        (SELECT COUNT(*)
         FROM attendance.Attendance
         WHERE AttendanceDate = CAST(GETDATE() AS DATE)
           AND AttendanceStatusId = 2
           AND IsActive = 1) AS AbsentEmployees,

        -- Leave
        (SELECT COUNT(*)
         FROM leave.LeaveApplication
         WHERE ApplicationStatus = 'Pending'
           AND IsActive = 1) AS PendingLeaveApplications,

        -- Payroll
        (SELECT COUNT(*)
         FROM payroll.Payroll
         WHERE PayrollStatus = 'Processed'
           AND IsActive = 1) AS ProcessedPayrolls,

        (SELECT COUNT(*)
         FROM payroll.Payroll
         WHERE PayrollStatus = 'Pending'
           AND IsActive = 1) AS PendingPayrolls,

        -- Recruitment
        (SELECT COUNT(*)
         FROM recruitment.JobOpening
         WHERE JobStatus = 'Open'
           AND IsActive = 1) AS OpenJobOpenings,

        (SELECT COUNT(*)
         FROM recruitment.JobApplication
         WHERE CurrentStage = 'Interview'
           AND IsActive = 1) AS InterviewCandidates,

        -- Performance
        (SELECT COUNT(*)
         FROM performance.PerformanceReview
         WHERE ReviewStatus = 'Completed'
           AND IsActive = 1) AS CompletedPerformanceReviews,

        (SELECT COUNT(*)
         FROM performance.PerformanceReview
         WHERE ReviewStatus = 'In Progress'
           AND IsActive = 1) AS PendingPerformanceReviews;
END;
GO