SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.Appraisal
(
    AppraisalId                INT IDENTITY(1,1) NOT NULL,

    PerformanceReviewId        INT NOT NULL,

    EmployeeId                 INT NOT NULL,

    AppraisalYear              SMALLINT NOT NULL,

    OverallRating              DECIMAL(3,1) NOT NULL,

    CurrentSalary              DECIMAL(18,2) NOT NULL,

    RevisedSalary              DECIMAL(18,2) NULL,

    IncrementPercentage        DECIMAL(5,2) NULL,

    BonusAmount                DECIMAL(18,2) NULL,

    PromotionRecommended       BIT NOT NULL DEFAULT(0),

    PromotionDesignationId     INT NULL,

    EffectiveDate              DATE NOT NULL,

    AppraisalStatus            VARCHAR(20) NOT NULL DEFAULT('PENDING'),

    ApprovedBy                 INT NULL,

    ApprovalDate               DATE NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_Appraisal
        PRIMARY KEY CLUSTERED (AppraisalId),

    CONSTRAINT UQ_Appraisal
        UNIQUE (PerformanceReviewId),

    CONSTRAINT CK_Appraisal_Year
        CHECK
        (
            AppraisalYear BETWEEN 2020 AND 2100
        ),

    CONSTRAINT CK_Appraisal_Rating
        CHECK
        (
            OverallRating BETWEEN 1 AND 5
        ),

    CONSTRAINT CK_Appraisal_Salary
        CHECK
        (
            CurrentSalary >= 0
            AND (RevisedSalary IS NULL OR RevisedSalary >= CurrentSalary)
        ),

    CONSTRAINT CK_Appraisal_Increment
        CHECK
        (
            IncrementPercentage IS NULL
            OR IncrementPercentage BETWEEN 0 AND 100
        ),

    CONSTRAINT CK_Appraisal_Bonus
        CHECK
        (
            BonusAmount IS NULL
            OR BonusAmount >= 0
        ),

    CONSTRAINT CK_Appraisal_Status
        CHECK
        (
            AppraisalStatus IN
            (
                'PENDING',
                'UNDER REVIEW',
                'APPROVED',
                'REJECTED'
            )
        ),

    CONSTRAINT CK_Appraisal_ApprovalDate
        CHECK
        (
            ApprovalDate IS NULL
            OR ApprovalDate >= EffectiveDate
        )
);
GO