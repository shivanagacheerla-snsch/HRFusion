SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.Candidate
(
    CandidateId             INT IDENTITY(1,1) NOT NULL,

    CandidateCode           VARCHAR(20) NOT NULL,

    FirstName               VARCHAR(100) NOT NULL,

    LastName                VARCHAR(100) NULL,

    GenderId                INT NOT NULL,

    DateOfBirth             DATE NULL,

    EmailAddress            VARCHAR(200) NOT NULL,

    MobileNumber            VARCHAR(20) NOT NULL,

    NationalityId           INT NULL,

    CurrentCompany          VARCHAR(200) NULL,

    CurrentDesignation      VARCHAR(200) NULL,

    TotalExperience         DECIMAL(4,1) NOT NULL DEFAULT(0),

    RelevantExperience      DECIMAL(4,1) NOT NULL DEFAULT(0),

    CurrentSalary           DECIMAL(18,2) NULL,

    ExpectedSalary          DECIMAL(18,2) NULL,

    CurrencyId              INT NULL,

    NoticePeriodDays        INT NULL,

    HighestQualification    VARCHAR(200) NULL,

    ResumeFilePath          VARCHAR(500) NULL,

    LinkedInProfile         VARCHAR(500) NULL,

    CurrentLocation         VARCHAR(200) NULL,

    CandidateStatus         VARCHAR(20) NOT NULL DEFAULT('NEW'),

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Candidate
        PRIMARY KEY CLUSTERED (CandidateId),

    CONSTRAINT UQ_Candidate_CandidateCode
        UNIQUE (CandidateCode),

    CONSTRAINT UQ_Candidate_Email
        UNIQUE (EmailAddress),

    CONSTRAINT CK_Candidate_Experience
        CHECK
        (
            TotalExperience >= 0
            AND RelevantExperience >= 0
            AND RelevantExperience <= TotalExperience
        ),

    CONSTRAINT CK_Candidate_Salary
        CHECK
        (
            CurrentSalary IS NULL
            OR CurrentSalary >= 0
        ),

    CONSTRAINT CK_Candidate_ExpectedSalary
        CHECK
        (
            ExpectedSalary IS NULL
            OR ExpectedSalary >= 0
        ),

    CONSTRAINT CK_Candidate_NoticePeriod
        CHECK
        (
            NoticePeriodDays IS NULL
            OR NoticePeriodDays >= 0
        ),

    CONSTRAINT CK_Candidate_Status
        CHECK
        (
            CandidateStatus IN
            (
                'NEW',
                'SHORTLISTED',
                'INTERVIEW',
                'SELECTED',
                'REJECTED',
                'HIRED',
                'WITHDRAWN'
            )
        )
);
GO