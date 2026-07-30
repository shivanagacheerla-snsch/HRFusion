SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.PerformanceReview
(
    PerformanceReviewId        INT IDENTITY(1,1) NOT NULL,

    EmployeeId                 INT NOT NULL,

    ReviewYear                 SMALLINT NOT NULL,

    ReviewPeriod               VARCHAR(20) NOT NULL,

    ReviewStartDate            DATE NOT NULL,

    ReviewEndDate              DATE NOT NULL,

    ReviewerId                 INT NOT NULL,

    ReviewDate                 DATE NULL,

    OverallRating              DECIMAL(3,1) NULL,

    ReviewStatus               VARCHAR(20) NOT NULL DEFAULT('PENDING'),

    EmployeeComments           VARCHAR(MAX) NULL,

    ReviewerComments           VARCHAR(MAX) NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_PerformanceReview
        PRIMARY KEY CLUSTERED (PerformanceReviewId),

    CONSTRAINT UQ_PerformanceReview
        UNIQUE
        (
            EmployeeId,
            ReviewYear,
            ReviewPeriod
        ),

    CONSTRAINT CK_PerformanceReview_Year
        CHECK
        (
            ReviewYear BETWEEN 2020 AND 2100
        ),

    CONSTRAINT CK_PerformanceReview_Period
        CHECK
        (
            ReviewPeriod IN
            (
                'Q1',
                'Q2',
                'Q3',
                'Q4',
                'HALF YEARLY',
                'ANNUAL'
            )
        ),

    CONSTRAINT CK_PerformanceReview_Dates
        CHECK
        (
            ReviewEndDate >= ReviewStartDate
        ),

    CONSTRAINT CK_PerformanceReview_Rating
        CHECK
        (
            OverallRating IS NULL
            OR OverallRating BETWEEN 1 AND 5
        ),

    CONSTRAINT CK_PerformanceReview_Status
        CHECK
        (
            ReviewStatus IN
            (
                'PENDING',
                'IN PROGRESS',
                'COMPLETED',
                'APPROVED',
                'REOPENED'
            )
        ),

    CONSTRAINT CK_PerformanceReview_ReviewDate
        CHECK
        (
            ReviewDate IS NULL
            OR ReviewDate >= ReviewStartDate
        )
);
GO