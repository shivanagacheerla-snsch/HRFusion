SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.InterviewFeedback
(
    InterviewFeedbackId         INT IDENTITY(1,1) NOT NULL,

    InterviewId                 INT NOT NULL,

    TechnicalRating             DECIMAL(3,1) NULL,

    CommunicationRating         DECIMAL(3,1) NULL,

    ProblemSolvingRating        DECIMAL(3,1) NULL,

    OverallRating               DECIMAL(3,1) NOT NULL,

    Recommendation              VARCHAR(20) NOT NULL,

    Strengths                   VARCHAR(MAX) NULL,

    AreasForImprovement         VARCHAR(MAX) NULL,

    InterviewComments           VARCHAR(MAX) NULL,

    FeedbackDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_InterviewFeedback
        PRIMARY KEY CLUSTERED (InterviewFeedbackId),

    CONSTRAINT UQ_InterviewFeedback_Interview
        UNIQUE (InterviewId),

    CONSTRAINT CK_InterviewFeedback_TechnicalRating
        CHECK (TechnicalRating IS NULL OR (TechnicalRating BETWEEN 1 AND 5)),

    CONSTRAINT CK_InterviewFeedback_CommunicationRating
        CHECK (CommunicationRating IS NULL OR (CommunicationRating BETWEEN 1 AND 5)),

    CONSTRAINT CK_InterviewFeedback_ProblemSolvingRating
        CHECK (ProblemSolvingRating IS NULL OR (ProblemSolvingRating BETWEEN 1 AND 5)),

    CONSTRAINT CK_InterviewFeedback_OverallRating
        CHECK (OverallRating BETWEEN 1 AND 5),

    CONSTRAINT CK_InterviewFeedback_Recommendation
        CHECK
        (
            Recommendation IN
            (
                'SELECT',
                'REJECT',
                'HOLD',
                'NEXT ROUND'
            )
        )
);
GO