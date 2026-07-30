SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.PerformanceRating
(
    PerformanceRatingId        INT IDENTITY(1,1) NOT NULL,

    PerformanceReviewId        INT NOT NULL,

    RatingCategory             VARCHAR(50) NOT NULL,

    Rating                     DECIMAL(3,1) NOT NULL,

    MaximumRating              DECIMAL(3,1) NOT NULL DEFAULT(5.0),

    Weightage                  DECIMAL(5,2) NOT NULL,

    Score                      DECIMAL(6,2) NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_PerformanceRating
        PRIMARY KEY CLUSTERED (PerformanceRatingId),

    CONSTRAINT UQ_PerformanceRating
        UNIQUE
        (
            PerformanceReviewId,
            RatingCategory
        ),

    CONSTRAINT CK_PerformanceRating_Category
        CHECK
        (
            RatingCategory IN
            (
                'QUALITY',
                'PRODUCTIVITY',
                'COMMUNICATION',
                'TEAMWORK',
                'LEADERSHIP',
                'ATTENDANCE',
                'INITIATIVE',
                'TECHNICAL SKILLS'
            )
        ),

    CONSTRAINT CK_PerformanceRating_Rating
        CHECK
        (
            Rating BETWEEN 1 AND 5
        ),

    CONSTRAINT CK_PerformanceRating_MaximumRating
        CHECK
        (
            MaximumRating > 0
        ),

    CONSTRAINT CK_PerformanceRating_Weightage
        CHECK
        (
            Weightage > 0
            AND Weightage <= 100
        ),

    CONSTRAINT CK_PerformanceRating_Score
        CHECK
        (
            Score IS NULL
            OR Score >= 0
        )
);
GO