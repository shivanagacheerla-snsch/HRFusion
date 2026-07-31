SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE integration.IntegrationLog
(
    IntegrationLogId        INT IDENTITY(1,1) NOT NULL,

    IntegrationQueueId      INT NULL,

    LogReferenceNo          VARCHAR(50) NOT NULL,

    IntegrationType         VARCHAR(50) NOT NULL,

    EntityName              VARCHAR(100) NOT NULL,

    EntityId                INT NOT NULL,

    OperationType           VARCHAR(20) NOT NULL,

    RequestPayload          NVARCHAR(MAX) NULL,

    ResponsePayload         NVARCHAR(MAX) NULL,

    ResponseCode            VARCHAR(20) NULL,

    ExecutionStatus         VARCHAR(20) NOT NULL,

    ExecutionStartDateTime  DATETIME NOT NULL,

    ExecutionEndDateTime    DATETIME NULL,

    DurationInMilliseconds  INT NULL,

    ErrorMessage            NVARCHAR(1000) NULL,

    StackTrace              NVARCHAR(MAX) NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL
                                CONSTRAINT DF_IntegrationLog_IsActive
                                DEFAULT (1),

    CreatedBy               VARCHAR(50) NOT NULL,

    CreatedDate             DATETIME NOT NULL
                                CONSTRAINT DF_IntegrationLog_CreatedDate
                                DEFAULT (GETDATE()),

    ModifiedBy              VARCHAR(50) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_IntegrationLog
        PRIMARY KEY CLUSTERED (IntegrationLogId),

    CONSTRAINT UQ_IntegrationLog_LogReferenceNo
        UNIQUE (LogReferenceNo),

    CONSTRAINT CK_IntegrationLog_OperationType
        CHECK
        (
            OperationType IN
            (
                'INSERT',
                'UPDATE',
                'DELETE'
            )
        ),

    CONSTRAINT CK_IntegrationLog_ExecutionStatus
        CHECK
        (
            ExecutionStatus IN
            (
                'SUCCESS',
                'FAILED',
                'TIMEOUT',
                'CANCELLED'
            )
        )
);
GO