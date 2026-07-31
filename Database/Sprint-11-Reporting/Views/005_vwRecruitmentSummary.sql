SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE VIEW reporting.vwRecruitmentSummary
AS

SELECT

    JA.JobApplicationId,
    JA.ApplicationNumber,
    JA.ApplicationDate,
    JA.ApplicationSource,
    JA.CurrentStage,

    JO.JobOpeningId,
    JO.JobCode,
    JO.JobTitle,
    JO.NumberOfPositions,
    JO.OpeningDate,
    JO.ClosingDate,
    JO.JobStatus,

    D.DepartmentName,
    DG.DesignationName,

    C.CandidateId,
    C.CandidateCode,

    CONCAT(
        C.FirstName,
        ' ',
        C.LastName
    ) AS CandidateName,

    G.GenderName,

    C.EmailAddress,
    C.MobileNumber,

    C.CurrentCompany,
    C.CurrentDesignation,

    C.TotalExperience,
    C.RelevantExperience,

    C.CurrentSalary,
    C.ExpectedSalary,

    C.NoticePeriodDays,
    C.CurrentLocation,
    C.CandidateStatus,

    JA.ExpectedJoiningDate,

    JA.IsActive,
    JA.CreatedDate

FROM recruitment.JobApplication JA

INNER JOIN recruitment.JobOpening JO
    ON JA.JobOpeningId = JO.JobOpeningId

INNER JOIN recruitment.Candidate C
    ON JA.CandidateId = C.CandidateId

INNER JOIN org.Department D
    ON JO.DepartmentId = D.DepartmentId

INNER JOIN org.Designation DG
    ON JO.DesignationId = DG.DesignationId

INNER JOIN lookup.Gender G
    ON C.GenderId = G.GenderId;
GO