SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE integration.IntegrationQueue
(
    IntegrationQueueId      INT IDENTITY(1,1) NOT NULL,

    QueueReferenceNo        VARCHAR(50) NOT NULL,

    IntegrationType         VARCHAR(50) NOT NULL,

    EntityName              VARCHAR(100) NOT NULL,

    EntityId                INT NOT NULL,

    OperationType           VARCHAR(20) NOT NULL,

    RequestPayload          NVARCHAR(MAX) NULL,

    ResponsePayload         NVARCHAR(MAX) NULL,

    QueueStatus             VARCHAR(20) NOT NULL,

    RetryCount              INT NOT NULL
                                CONSTRAINT DF_IntegrationQueue_RetryCount
                                DEFAULT(0),

    NextRetryDateTime       DATETIME NULL,

    ProcessedDateTime       DATETIME NULL,

    ErrorMessage            NVARCHAR(1000) NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL
                                CONSTRAINT DF_IntegrationQueue_IsActive
                                DEFAULT(1),

    CreatedBy               VARCHAR(50) NOT NULL,

    CreatedDate             DATETIME NOT NULL
                                CONSTRAINT DF_IntegrationQueue_CreatedDate
                                DEFAULT(GETDATE()),

    ModifiedBy              VARCHAR(50) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_IntegrationQueue
        PRIMARY KEY CLUSTERED (IntegrationQueueId),

    CONSTRAINT UQ_IntegrationQueue_QueueReferenceNo
        UNIQUE (QueueReferenceNo),

    CONSTRAINT CK_IntegrationQueue_OperationType
        CHECK (OperationType IN
        (
            'INSERT',
            'UPDATE',
            'DELETE'
        )),

    CONSTRAINT CK_IntegrationQueue_QueueStatus
        CHECK (QueueStatus IN
        (
            'PENDING',
            'PROCESSING',
            'SUCCESS',
            'FAILED',
            'RETRY'
        ))
);
GO