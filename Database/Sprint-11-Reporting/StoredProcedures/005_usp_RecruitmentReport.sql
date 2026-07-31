SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE reporting.usp_RecruitmentReport
(
    @JobOpeningId INT = NULL,
    @CandidateId INT = NULL,
    @DepartmentId INT = NULL,
    @DesignationId INT = NULL,
    @CurrentStage VARCHAR(100) = NULL,
    @JobStatus VARCHAR(50) = NULL,
    @ApplicationFromDate DATE = NULL,
    @ApplicationToDate DATE = NULL,
    @IsActive BIT = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        JobApplicationId,
        ApplicationNumber,
        ApplicationDate,
        ApplicationSource,
        CurrentStage,

        JobOpeningId,
        JobCode,
        JobTitle,

        DepartmentName,
        DesignationName,

        CandidateId,
        CandidateCode,
        CandidateName,

        GenderName,

        EmailAddress,
        MobileNumber,

        CurrentCompany,
        CurrentDesignation,

        TotalExperience,
        RelevantExperience,

        CurrentSalary,
        ExpectedSalary,

        NoticePeriodDays,
        CurrentLocation,

        CandidateStatus,
        ExpectedJoiningDate,

        JobStatus,

        IsActive,
        CreatedDate

    FROM reporting.vwRecruitmentSummary
    WHERE
        (@JobOpeningId IS NULL OR JobOpeningId = @JobOpeningId)
        AND (@CandidateId IS NULL OR CandidateId = @CandidateId)
        AND (@DepartmentId IS NULL OR DepartmentId = @DepartmentId)
        AND (@DesignationId IS NULL OR DesignationId = @DesignationId)
        AND (@CurrentStage IS NULL OR CurrentStage = @CurrentStage)
        AND (@JobStatus IS NULL OR JobStatus = @JobStatus)
        AND (@ApplicationFromDate IS NULL OR ApplicationDate >= @ApplicationFromDate)
        AND (@ApplicationToDate IS NULL OR ApplicationDate <= @ApplicationToDate)
        AND (@IsActive IS NULL OR IsActive = @IsActive)

    ORDER BY
        ApplicationDate DESC,
        CandidateName;
END;
GO