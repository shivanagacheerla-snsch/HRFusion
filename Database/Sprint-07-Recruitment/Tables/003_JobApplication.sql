SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.JobApplication
(
    JobApplicationId            INT IDENTITY(1,1) NOT NULL,

    JobOpeningId                INT NOT NULL,

    CandidateId                 INT NOT NULL,

    ApplicationNumber           VARCHAR(30) NOT NULL,

    ApplicationDate             DATE NOT NULL,

    ApplicationSource           VARCHAR(30) NOT NULL,

    CurrentStage                VARCHAR(30) NOT NULL DEFAULT('APPLIED'),

    AppliedSalary               DECIMAL(18,2) NULL,

    ExpectedJoiningDate         DATE NULL,

    RecruiterId                 INT NULL,

    ReferredByEmployeeId        INT NULL,

    Remarks                     VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_JobApplication
        PRIMARY KEY CLUSTERED (JobApplicationId),

    CONSTRAINT UQ_JobApplication_ApplicationNumber
        UNIQUE (ApplicationNumber),

    CONSTRAINT UQ_JobApplication
        UNIQUE (JobOpeningId, CandidateId),

    CONSTRAINT CK_JobApplication_Source
        CHECK
        (
            ApplicationSource IN
            (
                'CAREER PORTAL',
                'LINKEDIN',
                'NAUKRI',
                'INDEED',
                'REFERRAL',
                'CONSULTANCY',
                'WALK-IN',
                'OTHER'
            )
        ),

    CONSTRAINT CK_JobApplication_Stage
        CHECK
        (
            CurrentStage IN
            (
                'APPLIED',
                'SCREENING',
                'SHORTLISTED',
                'INTERVIEW',
                'OFFERED',
                'HIRED',
                'REJECTED',
                'WITHDRAWN'
            )
        ),

    CONSTRAINT CK_JobApplication_AppliedSalary
        CHECK
        (
            AppliedSalary IS NULL
            OR AppliedSalary >= 0
        )
);
GO