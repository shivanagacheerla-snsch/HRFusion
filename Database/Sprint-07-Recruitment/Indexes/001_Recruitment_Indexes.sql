CREATE NONCLUSTERED INDEX IX_JobOpening_DepartmentId
ON recruitment.JobOpening(DepartmentId);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_DesignationId
ON recruitment.JobOpening(DesignationId);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_EmploymentTypeId
ON recruitment.JobOpening(EmploymentTypeId);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_HiringManagerId
ON recruitment.JobOpening(HiringManagerId);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_CurrencyId
ON recruitment.JobOpening(CurrencyId);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_Status
ON recruitment.JobOpening(JobStatus);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_OpeningDate
ON recruitment.JobOpening(OpeningDate);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_ClosingDate
ON recruitment.JobOpening(ClosingDate);
GO

CREATE NONCLUSTERED INDEX IX_JobOpening_IsActive
ON recruitment.JobOpening(IsActive);
GO

------------------------------------------------------------
-- Candidate
------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_Candidate_GenderId
ON recruitment.Candidate(GenderId);
GO

CREATE NONCLUSTERED INDEX IX_Candidate_NationalityId
ON recruitment.Candidate(NationalityId);
GO

CREATE NONCLUSTERED INDEX IX_Candidate_QualificationId
ON recruitment.Candidate(QualificationId);
GO

CREATE NONCLUSTERED INDEX IX_Candidate_CurrencyId
ON recruitment.Candidate(CurrencyId);
GO

CREATE NONCLUSTERED INDEX IX_Candidate_Status
ON recruitment.Candidate(CandidateStatus);
GO

CREATE NONCLUSTERED INDEX IX_Candidate_MobileNumber
ON recruitment.Candidate(MobileNumber);
GO

CREATE NONCLUSTERED INDEX IX_Candidate_IsActive
ON recruitment.Candidate(IsActive);
GO

------------------------------------------------------------
-- JobApplication
------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_JobApplication_JobOpeningId
ON recruitment.JobApplication(JobOpeningId);
GO

CREATE NONCLUSTERED INDEX IX_JobApplication_CandidateId
ON recruitment.JobApplication(CandidateId);
GO

CREATE NONCLUSTERED INDEX IX_JobApplication_RecruiterId
ON recruitment.JobApplication(RecruiterId);
GO

CREATE NONCLUSTERED INDEX IX_JobApplication_ReferredByEmployeeId
ON recruitment.JobApplication(ReferredByEmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_JobApplication_CurrentStage
ON recruitment.JobApplication(CurrentStage);
GO

CREATE NONCLUSTERED INDEX IX_JobApplication_ApplicationDate
ON recruitment.JobApplication(ApplicationDate);
GO

CREATE NONCLUSTERED INDEX IX_JobApplication_IsActive
ON recruitment.JobApplication(IsActive);
GO

------------------------------------------------------------
-- Interview
------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_Interview_JobApplicationId
ON recruitment.Interview(JobApplicationId);
GO

CREATE NONCLUSTERED INDEX IX_Interview_InterviewerId
ON recruitment.Interview(InterviewerId);
GO

CREATE NONCLUSTERED INDEX IX_Interview_DateTime
ON recruitment.Interview(InterviewDateTime);
GO

CREATE NONCLUSTERED INDEX IX_Interview_Status
ON recruitment.Interview(InterviewStatus);
GO

CREATE NONCLUSTERED INDEX IX_Interview_IsActive
ON recruitment.Interview(IsActive);
GO

------------------------------------------------------------
-- InterviewFeedback
------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_InterviewFeedback_InterviewId
ON recruitment.InterviewFeedback(InterviewId);
GO

CREATE NONCLUSTERED INDEX IX_InterviewFeedback_Recommendation
ON recruitment.InterviewFeedback(Recommendation);
GO

CREATE NONCLUSTERED INDEX IX_InterviewFeedback_FeedbackDate
ON recruitment.InterviewFeedback(FeedbackDate);
GO

CREATE NONCLUSTERED INDEX IX_InterviewFeedback_IsActive
ON recruitment.InterviewFeedback(IsActive);
GO

------------------------------------------------------------
-- JobOffer
------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_JobOffer_JobApplicationId
ON recruitment.JobOffer(JobApplicationId);
GO

CREATE NONCLUSTERED INDEX IX_JobOffer_DepartmentId
ON recruitment.JobOffer(OfferedDepartmentId);
GO

CREATE NONCLUSTERED INDEX IX_JobOffer_DesignationId
ON recruitment.JobOffer(OfferedDesignationId);
GO

CREATE NONCLUSTERED INDEX IX_JobOffer_CurrencyId
ON recruitment.JobOffer(CurrencyId);
GO

CREATE NONCLUSTERED INDEX IX_JobOffer_Status
ON recruitment.JobOffer(OfferStatus);
GO

CREATE NONCLUSTERED INDEX IX_JobOffer_JoiningDate
ON recruitment.JobOffer(JoiningDate);
GO

CREATE NONCLUSTERED INDEX IX_JobOffer_IsActive
ON recruitment.JobOffer(IsActive);
GO

------------------------------------------------------------
-- CandidateDocument
------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_CandidateDocument_CandidateId
ON recruitment.CandidateDocument(CandidateId);
GO

CREATE NONCLUSTERED INDEX IX_CandidateDocument_DocumentTypeId
ON recruitment.CandidateDocument(DocumentTypeId);
GO

CREATE NONCLUSTERED INDEX IX_CandidateDocument_UploadedDate
ON recruitment.CandidateDocument(UploadedDate);
GO

CREATE NONCLUSTERED INDEX IX_CandidateDocument_IsActive
ON recruitment.CandidateDocument(IsActive);
GO