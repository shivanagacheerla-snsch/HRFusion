SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.Interview
(
    InterviewId                 INT IDENTITY(1,1) NOT NULL,

    JobApplicationId            INT NOT NULL,

    InterviewRound              INT NOT NULL,

    InterviewType               VARCHAR(30) NOT NULL,

    InterviewMode               VARCHAR(20) NOT NULL,

    InterviewDateTime           DATETIME NOT NULL,

    DurationMinutes             INT NULL,

    InterviewerId               INT NOT NULL,

    InterviewLocation           VARCHAR(200) NULL,

    MeetingLink                 VARCHAR(500) NULL,

    InterviewStatus             VARCHAR(20) NOT NULL DEFAULT('SCHEDULED'),

    Remarks                     VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_Interview
        PRIMARY KEY CLUSTERED (InterviewId),

    CONSTRAINT UQ_Interview_Round
        UNIQUE (JobApplicationId, InterviewRound),

    CONSTRAINT CK_Interview_Round
        CHECK (InterviewRound > 0),

    CONSTRAINT CK_Interview_Duration
        CHECK
        (
            DurationMinutes IS NULL
            OR DurationMinutes > 0
        ),

    CONSTRAINT CK_Interview_Type
        CHECK
        (
            InterviewType IN
            (
                'SCREENING',
                'TECHNICAL',
                'MANAGERIAL',
                'HR',
                'FINAL'
            )
        ),

    CONSTRAINT CK_Interview_Mode
        CHECK
        (
            InterviewMode IN
            (
                'ONLINE',
                'OFFLINE',
                'TELEPHONIC'
            )
        ),

    CONSTRAINT CK_Interview_Status
        CHECK
        (
            InterviewStatus IN
            (
                'SCHEDULED',
                'COMPLETED',
                'CANCELLED',
                'NO SHOW',
                'RESCHEDULED'
            )
        )
);
GO