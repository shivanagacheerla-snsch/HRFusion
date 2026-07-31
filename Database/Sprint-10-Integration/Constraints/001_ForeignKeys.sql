SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
IntegrationLog
***************************************************************************************************/

ALTER TABLE integration.IntegrationLog
ADD CONSTRAINT FK_IntegrationLog_IntegrationQueue
FOREIGN KEY (IntegrationQueueId)
REFERENCES integration.IntegrationQueue(IntegrationQueueId);
GO


/***************************************************************************************************
EmailHistory
***************************************************************************************************/

ALTER TABLE integration.EmailHistory
ADD CONSTRAINT FK_EmailHistory_EmailQueue
FOREIGN KEY (EmailQueueId)
REFERENCES integration.EmailQueue(EmailQueueId);
GO


/***************************************************************************************************
Notification
***************************************************************************************************/

ALTER TABLE integration.Notification
ADD CONSTRAINT FK_Notification_User
FOREIGN KEY (UserId)
REFERENCES security.[User](UserId);
GO


/***************************************************************************************************
AuditLog
***************************************************************************************************/

ALTER TABLE integration.AuditLog
ADD CONSTRAINT FK_AuditLog_User
FOREIGN KEY (UserId)
REFERENCES security.[User](UserId);
GO