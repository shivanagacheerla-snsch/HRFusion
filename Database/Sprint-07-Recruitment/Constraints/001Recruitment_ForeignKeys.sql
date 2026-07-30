ALTER TABLE recruitment.JobOpening
ADD CONSTRAINT FK_JobOpening_Department
FOREIGN KEY (DepartmentId)
REFERENCES org.Department(DepartmentId);
GO

ALTER TABLE recruitment.JobOpening
ADD CONSTRAINT FK_JobOpening_Designation
FOREIGN KEY (DesignationId)
REFERENCES org.Designation(DesignationId);
GO

ALTER TABLE recruitment.JobOpening
ADD CONSTRAINT FK_JobOpening_EmploymentType
FOREIGN KEY (EmploymentTypeId)
REFERENCES lookup.EmploymentType(EmploymentTypeId);
GO

ALTER TABLE recruitment.JobOpening
ADD CONSTRAINT FK_JobOpening_HiringManager
FOREIGN KEY (HiringManagerId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE recruitment.JobOpening
ADD CONSTRAINT FK_JobOpening_Currency
FOREIGN KEY (CurrencyId)
REFERENCES lookup.Currency(CurrencyId);
GO

------------------------------------------------------------
-- Candidate
------------------------------------------------------------

ALTER TABLE recruitment.Candidate
ADD CONSTRAINT FK_Candidate_Gender
FOREIGN KEY (GenderId)
REFERENCES lookup.Gender(GenderId);
GO

ALTER TABLE recruitment.Candidate
ADD CONSTRAINT FK_Candidate_Nationality
FOREIGN KEY (NationalityId)
REFERENCES lookup.Nationality(NationalityId);
GO

ALTER TABLE recruitment.Candidate
ADD CONSTRAINT FK_Candidate_Currency
FOREIGN KEY (CurrencyId)
REFERENCES lookup.Currency(CurrencyId);
GO

------------------------------------------------------------
-- JobApplication
------------------------------------------------------------

ALTER TABLE recruitment.JobApplication
ADD CONSTRAINT FK_JobApplication_JobOpening
FOREIGN KEY (JobOpeningId)
REFERENCES recruitment.JobOpening(JobOpeningId);
GO

ALTER TABLE recruitment.JobApplication
ADD CONSTRAINT FK_JobApplication_Candidate
FOREIGN KEY (CandidateId)
REFERENCES recruitment.Candidate(CandidateId);
GO

ALTER TABLE recruitment.JobApplication
ADD CONSTRAINT FK_JobApplication_Recruiter
FOREIGN KEY (RecruiterId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE recruitment.JobApplication
ADD CONSTRAINT FK_JobApplication_ReferredByEmployee
FOREIGN KEY (ReferredByEmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

------------------------------------------------------------
-- Interview
------------------------------------------------------------

ALTER TABLE recruitment.Interview
ADD CONSTRAINT FK_Interview_JobApplication
FOREIGN KEY (JobApplicationId)
REFERENCES recruitment.JobApplication(JobApplicationId);
GO

ALTER TABLE recruitment.Interview
ADD CONSTRAINT FK_Interview_Interviewer
FOREIGN KEY (InterviewerId)
REFERENCES hr.Employee(EmployeeId);
GO

------------------------------------------------------------
-- InterviewFeedback
------------------------------------------------------------

ALTER TABLE recruitment.InterviewFeedback
ADD CONSTRAINT FK_InterviewFeedback_Interview
FOREIGN KEY (InterviewId)
REFERENCES recruitment.Interview(InterviewId);
GO

------------------------------------------------------------
-- JobOffer
------------------------------------------------------------

ALTER TABLE recruitment.JobOffer
ADD CONSTRAINT FK_JobOffer_JobApplication
FOREIGN KEY (JobApplicationId)
REFERENCES recruitment.JobApplication(JobApplicationId);
GO

ALTER TABLE recruitment.JobOffer
ADD CONSTRAINT FK_JobOffer_Department
FOREIGN KEY (OfferedDepartmentId)
REFERENCES org.Department(DepartmentId);
GO

ALTER TABLE recruitment.JobOffer
ADD CONSTRAINT FK_JobOffer_Designation
FOREIGN KEY (OfferedDesignationId)
REFERENCES org.Designation(DesignationId);
GO

ALTER TABLE recruitment.JobOffer
ADD CONSTRAINT FK_JobOffer_Currency
FOREIGN KEY (CurrencyId)
REFERENCES lookup.Currency(CurrencyId);
GO

------------------------------------------------------------
-- CandidateDocument
------------------------------------------------------------

ALTER TABLE recruitment.CandidateDocument
ADD CONSTRAINT FK_CandidateDocument_Candidate
FOREIGN KEY (CandidateId)
REFERENCES recruitment.Candidate(CandidateId);
GO

ALTER TABLE recruitment.CandidateDocument
ADD CONSTRAINT FK_CandidateDocument_DocumentType
FOREIGN KEY (DocumentTypeId)
REFERENCES lookup.DocumentType(DocumentTypeId);
GO