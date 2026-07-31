SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE integration.EmailQueue
(
    EmailQueueId            INT IDENTITY(1,1) NOT NULL,

    EmailReferenceNo        VARCHAR(50) NOT NULL,

    EmailTo                 VARCHAR(500) NOT NULL,

    EmailCC                 VARCHAR(1000) NULL,

    EmailBCC                VARCHAR(1000) NULL,

    EmailSubject            VARCHAR(500) NOT NULL,

    EmailBody               NVARCHAR(MAX) NOT NULL,

    AttachmentPath          VARCHAR(1000) NULL,

    EmailPriority           VARCHAR(20) NOT NULL,

    QueueStatus             VARCHAR(20) NOT NULL,

    RetryCount              INT NOT NULL
                                CONSTRAINT DF_EmailQueue_RetryCount
                                DEFAULT (0),

    NextRetryDateTime       DATETIME NULL,

    ScheduledDateTime       DATETIME NULL,

    SentDateTime            DATETIME NULL,

    ErrorMessage            NVARCHAR(1000) NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL
                                CONSTRAINT DF_EmailQueue_IsActive
                                DEFAULT (1),

    CreatedBy               VARCHAR(50) NOT NULL,

    CreatedDate             DATETIME NOT NULL
                                CONSTRAINT DF_EmailQueue_CreatedDate
                                DEFAULT (GETDATE()),

    ModifiedBy              VARCHAR(50) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_EmailQueue
        PRIMARY KEY CLUSTERED (EmailQueueId),

    CONSTRAINT UQ_EmailQueue_EmailReferenceNo
        UNIQUE (EmailReferenceNo),

    CONSTRAINT CK_EmailQueue_EmailPriority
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

    CONSTRAINT CK_EmailQueue_QueueStatus
        CHECK
        (
            QueueStatus IN
            (
                'PENDING',
                'PROCESSING',
                'SENT',
                'FAILED',
                'RETRY'
            )
        )
);
GO