SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE performance.TrainingPlan
(
    TrainingPlanId             INT IDENTITY(1,1) NOT NULL,

    PerformanceReviewId        INT NOT NULL,

    EmployeeId                 INT NOT NULL,

    TrainingTitle              VARCHAR(200) NOT NULL,

    TrainingCategory           VARCHAR(50) NOT NULL,

    TrainingDescription        VARCHAR(MAX) NULL,

    Priority                   VARCHAR(20) NOT NULL DEFAULT('MEDIUM'),

    PlannedStartDate           DATE NULL,

    PlannedEndDate             DATE NULL,

    CompletionDate             DATE NULL,

    TrainingStatus             VARCHAR(20) NOT NULL DEFAULT('PLANNED'),

    RecommendedBy              INT NOT NULL,

    CompletionPercentage       DECIMAL(5,2) NOT NULL DEFAULT(0),

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_TrainingPlan
        PRIMARY KEY CLUSTERED (TrainingPlanId),

    CONSTRAINT CK_TrainingPlan_Category
        CHECK
        (
            TrainingCategory IN
            (
                'TECHNICAL',
                'FUNCTIONAL',
                'SOFT SKILLS',
                'LEADERSHIP',
                'COMPLIANCE',
                'CERTIFICATION'
            )
        ),

    CONSTRAINT CK_TrainingPlan_Priority
        CHECK
        (
            Priority IN
            (
                'LOW',
                'MEDIUM',
                'HIGH',
                'CRITICAL'
            )
        ),

    CONSTRAINT CK_TrainingPlan_Status
        CHECK
        (
            TrainingStatus IN
            (
                'PLANNED',
                'IN PROGRESS',
                'COMPLETED',
                'CANCELLED'
            )
        ),

    CONSTRAINT CK_TrainingPlan_Percentage
        CHECK
        (
            CompletionPercentage BETWEEN 0 AND 100
        ),

    CONSTRAINT CK_TrainingPlan_Dates
        CHECK
        (
            PlannedEndDate IS NULL
            OR PlannedStartDate IS NULL
            OR PlannedEndDate >= PlannedStartDate
        ),

    CONSTRAINT CK_TrainingPlan_CompletionDate
        CHECK
        (
            CompletionDate IS NULL
            OR PlannedStartDate IS NULL
            OR CompletionDate >= PlannedStartDate
        )
);
GO