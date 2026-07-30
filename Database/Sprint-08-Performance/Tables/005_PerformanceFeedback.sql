SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.PerformanceFeedback
(
    PerformanceFeedbackId      INT IDENTITY(1,1) NOT NULL,

    PerformanceReviewId        INT NOT NULL,

    FeedbackType               VARCHAR(20) NOT NULL,

    Strengths                  VARCHAR(MAX) NULL,

    Achievements               VARCHAR(MAX) NULL,

    AreasForImprovement        VARCHAR(MAX) NULL,

    DevelopmentPlan            VARCHAR(MAX) NULL,

    FeedbackComments           VARCHAR(MAX) NULL,

    AcknowledgedByEmployee     BIT NOT NULL DEFAULT(0),

    AcknowledgedDate           DATE NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_PerformanceFeedback
        PRIMARY KEY CLUSTERED (PerformanceFeedbackId),

    CONSTRAINT UQ_PerformanceFeedback
        UNIQUE (PerformanceReviewId),

    CONSTRAINT CK_PerformanceFeedback_Type
        CHECK
        (
            FeedbackType IN
            (
                'MANAGER',
                'SELF',
                'HR',
                'FINAL'
            )
        ),

    CONSTRAINT CK_PerformanceFeedback_AcknowledgedDate
        CHECK
        (
            AcknowledgedDate IS NULL
            OR AcknowledgedDate >= CreatedDate
        )
);
GO