ALTER TABLE recruitment.Candidate
ADD QualificationId INT NULL;
GO


ALTER TABLE recruitment.Candidate
DROP COLUMN HighestQualification;
GO

ALTER TABLE recruitment.Candidate
ADD CONSTRAINT FK_Candidate_Qualification
FOREIGN KEY (QualificationId)
REFERENCES lookup.Qualification(QualificationId);
GO