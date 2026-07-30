SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.Goal
(
    GoalId                  INT IDENTITY(1,1) NOT NULL,

    GoalCode                VARCHAR(20) NOT NULL,

    GoalName                VARCHAR(200) NOT NULL,

    GoalCategory            VARCHAR(50) NOT NULL,

    GoalDescription         VARCHAR(MAX) NULL,

    GoalWeightage           DECIMAL(5,2) NOT NULL,

    EffectiveFrom           DATE NOT NULL,

    EffectiveTo             DATE NULL,

    IsMandatory             BIT NOT NULL DEFAULT(0),

    IsActive                BIT NOT NULL DEFAULT(1),

    Remarks                 VARCHAR(500) NULL,

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Goal
        PRIMARY KEY CLUSTERED (GoalId),

    CONSTRAINT UQ_Goal_GoalCode
        UNIQUE (GoalCode),

    CONSTRAINT UQ_Goal_GoalName
        UNIQUE (GoalName),

    CONSTRAINT CK_Goal_Weightage
        CHECK
        (
            GoalWeightage > 0
            AND GoalWeightage <= 100
        ),

    CONSTRAINT CK_Goal_Category
        CHECK
        (
            GoalCategory IN
            (
                'TECHNICAL',
                'FUNCTIONAL',
                'BEHAVIORAL',
                'LEADERSHIP',
                'ORGANIZATIONAL'
            )
        ),

    CONSTRAINT CK_Goal_Dates
        CHECK
        (
            EffectiveTo IS NULL
            OR EffectiveTo >= EffectiveFrom
        )
);
GO