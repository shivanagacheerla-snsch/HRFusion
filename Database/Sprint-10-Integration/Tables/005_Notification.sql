SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE integration.Notification
(
    NotificationId          INT IDENTITY(1,1) NOT NULL,

    NotificationReferenceNo VARCHAR(50) NOT NULL,

    UserId                  INT NOT NULL,

    NotificationType        VARCHAR(30) NOT NULL,

    NotificationTitle       VARCHAR(200) NOT NULL,

    NotificationMessage     NVARCHAR(1000) NOT NULL,

    ReferenceEntity         VARCHAR(100) NULL,

    ReferenceId             INT NULL,

    Priority                VARCHAR(20) NOT NULL,

    IsRead                  BIT NOT NULL
                                CONSTRAINT DF_Notification_IsRead
                                DEFAULT (0),

    ReadDateTime            DATETIME NULL,

    ExpiryDate              DATETIME NULL,

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL
                                CONSTRAINT DF_Notification_IsActive
                                DEFAULT (1),

    CreatedBy               VARCHAR(50) NOT NULL,

    CreatedDate             DATETIME NOT NULL
                                CONSTRAINT DF_Notification_CreatedDate
                                DEFAULT (GETDATE()),

    ModifiedBy              VARCHAR(50) NULL,

    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_Notification
        PRIMARY KEY CLUSTERED (NotificationId),

    CONSTRAINT UQ_Notification_ReferenceNo
        UNIQUE (NotificationReferenceNo),

    CONSTRAINT CK_Notification_Type
        CHECK
        (
            NotificationType IN
            (
                'INFORMATION',
                'SUCCESS',
                'WARNING',
                'ERROR'
            )
        ),

    CONSTRAINT CK_Notification_Priority
        CHECK
        (
            Priority IN
            (
                'LOW',
                'MEDIUM',
                'HIGH',
                'CRITICAL'
            )
        )
);
GO