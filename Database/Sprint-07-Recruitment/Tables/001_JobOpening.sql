SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.JobOpening
(
    JobOpeningId            INT IDENTITY(1,1) NOT NULL,

    JobCode                 VARCHAR(20) NOT NULL,

    JobTitle                VARCHAR(100) NOT NULL,

    DepartmentId            INT NOT NULL,

    DesignationId           INT NOT NULL,

    EmploymentTypeId        INT NOT NULL,

    HiringManagerId         INT NOT NULL,

    NumberOfPositions       INT NOT NULL DEFAULT(1),

    ExperienceFrom          DECIMAL(4,1) NOT NULL,

    ExperienceTo            DECIMAL(4,1) NOT NULL,

    MinimumSalary           DECIMAL(18,2) NULL,

    MaximumSalary           DECIMAL(18,2) NULL,

    CurrencyId              INT NOT NULL,

    JobDescription          VARCHAR(MAX) NULL,

    RequiredSkills          VARCHAR(MAX) NULL,

    Location                VARCHAR(100) NULL,

    OpeningDate             DATE NOT NULL,

    ClosingDate             DATE NULL,

    JobStatus               VARCHAR(20) NOT NULL DEFAULT('OPEN'),

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,

    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(100) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_JobOpening
        PRIMARY KEY CLUSTERED (JobOpeningId),

    CONSTRAINT UQ_JobOpening_JobCode
        UNIQUE (JobCode),

    CONSTRAINT CK_JobOpening_NumberOfPositions
        CHECK (NumberOfPositions > 0),

    CONSTRAINT CK_JobOpening_Experience
        CHECK (ExperienceTo >= ExperienceFrom),

    CONSTRAINT CK_JobOpening_Salary
        CHECK
        (
            MaximumSalary IS NULL
            OR
            MinimumSalary IS NULL
            OR
            MaximumSalary >= MinimumSalary
        ),

    CONSTRAINT CK_JobOpening_Dates
        CHECK
        (
            ClosingDate IS NULL
            OR
            ClosingDate >= OpeningDate
        ),

    CONSTRAINT CK_JobOpening_Status
        CHECK
        (
            JobStatus IN
            (
                'OPEN',
                'ON HOLD',
                'CLOSED',
                'CANCELLED'
            )
        )
);
GO