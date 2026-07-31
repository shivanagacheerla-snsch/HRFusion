SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE integration.EmailHistory
(
    EmailHistoryId          INT IDENTITY(1,1) NOT NULL,

    EmailQueueId            INT NULL,

    EmailReferenceNo        VARCHAR(50) NOT NULL,

    EmailTo                 VARCHAR(500) NOT NULL,

    EmailCC                 VARCHAR(1000) NULL,

    EmailBCC                VARCHAR(1000) NULL,

    EmailSubject            VARCHAR(500) NOT NULL,

    EmailBody               NVARCHAR(MAX) NOT NULL,

    AttachmentPath          VARCHAR(1000) NULL,

    EmailPriority           VARCHAR(20) NOT NULL,

    DeliveryStatus          VARCHAR(20) NOT NULL,

    SentDateTime            DATETIME NULL,

    DeliveryDateTime        DATETIME NULL,

    ErrorMessage            NVARCHAR(1000) NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL
                                CONSTRAINT DF_EmailHistory_IsActive
                                DEFAULT (1),

    CreatedBy               VARCHAR(50) NOT NULL,

    CreatedDate             DATETIME NOT NULL
                                CONSTRAINT DF_EmailHistory_CreatedDate
                                DEFAULT (GETDATE()),

    ModifiedBy              VARCHAR(50) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_EmailHistory
        PRIMARY KEY CLUSTERED (EmailHistoryId),

    CONSTRAINT UQ_EmailHistory_EmailReferenceNo
        UNIQUE (EmailReferenceNo),

    CONSTRAINT CK_EmailHistory_EmailPriority
        CHECK
        (
            EmailPriority IN
            (
                'LOW',
                'MEDIUM',
                'HIGH',
                'CRITICAL'
            )
        ),

    CONSTRAINT CK_EmailHistory_DeliveryStatus
        CHECK
        (
            DeliveryStatus IN
            (
                'SENT',
                'DELIVERED',
                'FAILED',
                'BOUNCED'
            )
        )
);
GO