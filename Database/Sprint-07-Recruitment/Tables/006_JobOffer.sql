SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.JobOffer
(
    JobOfferId                 INT IDENTITY(1,1) NOT NULL,

    JobApplicationId           INT NOT NULL,

    OfferNumber                VARCHAR(30) NOT NULL,

    OfferedDesignationId       INT NOT NULL,

    OfferedDepartmentId        INT NOT NULL,

    OfferedSalary              DECIMAL(18,2) NOT NULL,

    CurrencyId                 INT NOT NULL,

    JoiningDate                DATE NULL,

    OfferDate                  DATE NOT NULL,

    OfferExpiryDate            DATE NOT NULL,

    OfferStatus                VARCHAR(20) NOT NULL DEFAULT('PENDING'),

    AcceptedDate               DATE NULL,

    RejectedDate               DATE NULL,

    RejectionReason            VARCHAR(500) NULL,

    Remarks                    VARCHAR(500) NULL,

    IsActive                   BIT NOT NULL DEFAULT(1),

    CreatedBy                  VARCHAR(100) NOT NULL,

    CreatedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                 VARCHAR(100) NULL,

    ModifiedDate               DATETIME NULL,

    CONSTRAINT PK_JobOffer
        PRIMARY KEY CLUSTERED (JobOfferId),

    CONSTRAINT UQ_JobOffer_OfferNumber
        UNIQUE (OfferNumber),

    CONSTRAINT UQ_JobOffer_Application
        UNIQUE (JobApplicationId),

    CONSTRAINT CK_JobOffer_Salary
        CHECK (OfferedSalary > 0),

    CONSTRAINT CK_JobOffer_Dates
        CHECK
        (
            OfferExpiryDate >= OfferDate
        ),

    CONSTRAINT CK_JobOffer_Status
        CHECK
        (
            OfferStatus IN
            (
                'PENDING',
                'ACCEPTED',
                'REJECTED',
                'EXPIRED',
                'WITHDRAWN'
            )
        ),

    CONSTRAINT CK_JobOffer_AcceptedDate
        CHECK
        (
            AcceptedDate IS NULL
            OR AcceptedDate >= OfferDate
        ),

    CONSTRAINT CK_JobOffer_RejectedDate
        CHECK
        (
            RejectedDate IS NULL
            OR RejectedDate >= OfferDate
        )
);
GO