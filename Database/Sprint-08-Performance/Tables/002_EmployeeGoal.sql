SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.EmployeeGoal
(
    EmployeeGoalId             INT IDENTITY(1,1) NOT NULL,

    EmployeeId                 INT NOT NULL,

    GoalId                     INT NOT NULL,

    GoalYear                   SMALLINT NOT NULL,

    AssignedBy                 INT NOT NULL,

    AssignedDate               DATE NOT NULL,

    TargetValue                DECIMAL(18,2) NULL,

    AchievedValue              DECIMAL(18,2) NULL DEFAULT(0),

    AchievementPercentage      DECIMAL(5,2) NULL DEFAULT(0),

    GoalStatus                 VARCHAR(20) NOT NULL DEFAULT('ASSIGNED'),

    CompletionDate             DATE NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_EmployeeGoal
        PRIMARY KEY CLUSTERED (EmployeeGoalId),

    CONSTRAINT UQ_EmployeeGoal
        UNIQUE(EmployeeId, GoalId, GoalYear),

    CONSTRAINT CK_EmployeeGoal_Year
        CHECK
        (
            GoalYear >= 2020
            AND GoalYear <= 2100
        ),

    CONSTRAINT CK_EmployeeGoal_Target
        CHECK
        (
            TargetValue IS NULL
            OR TargetValue >= 0
        ),

    CONSTRAINT CK_EmployeeGoal_Achieved
        CHECK
        (
            AchievedValue IS NULL
            OR AchievedValue >= 0
        ),

    CONSTRAINT CK_EmployeeGoal_Percentage
        CHECK
        (
            AchievementPercentage >= 0
            AND AchievementPercentage <= 100
        ),

    CONSTRAINT CK_EmployeeGoal_Status
        CHECK
        (
            GoalStatus IN
            (
                'ASSIGNED',
                'IN PROGRESS',
                'COMPLETED',
                'CANCELLED'
            )
        ),

    CONSTRAINT CK_EmployeeGoal_CompletionDate
        CHECK
        (
            CompletionDate IS NULL
            OR CompletionDate >= AssignedDate
        )
);
GO