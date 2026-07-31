SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
IntegrationQueue
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_IntegrationQueue_IntegrationType
ON integration.IntegrationQueue (IntegrationType);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationQueue_EntityName
ON integration.IntegrationQueue (EntityName);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationQueue_EntityId
ON integration.IntegrationQueue (EntityId);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationQueue_QueueStatus
ON integration.IntegrationQueue (QueueStatus);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationQueue_NextRetryDateTime
ON integration.IntegrationQueue (NextRetryDateTime);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationQueue_IsActive
ON integration.IntegrationQueue (IsActive);
GO


/***************************************************************************************************
IntegrationLog
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_IntegrationLog_IntegrationQueueId
ON integration.IntegrationLog (IntegrationQueueId);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationLog_IntegrationType
ON integration.IntegrationLog (IntegrationType);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationLog_EntityName
ON integration.IntegrationLog (EntityName);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationLog_EntityId
ON integration.IntegrationLog (EntityId);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationLog_ExecutionStatus
ON integration.IntegrationLog (ExecutionStatus);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationLog_ExecutionStartDateTime
ON integration.IntegrationLog (ExecutionStartDateTime);
GO

CREATE NONCLUSTERED INDEX IX_IntegrationLog_IsActive
ON integration.IntegrationLog (IsActive);
GO


/***************************************************************************************************
EmailQueue
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_EmailQueue_QueueStatus
ON integration.EmailQueue (QueueStatus);
GO

CREATE NONCLUSTERED INDEX IX_EmailQueue_EmailPriority
ON integration.EmailQueue (EmailPriority);
GO

CREATE NONCLUSTERED INDEX IX_EmailQueue_ScheduledDateTime
ON integration.EmailQueue (ScheduledDateTime);
GO

CREATE NONCLUSTERED INDEX IX_EmailQueue_NextRetryDateTime
ON integration.EmailQueue (NextRetryDateTime);
GO

CREATE NONCLUSTERED INDEX IX_EmailQueue_IsActive
ON integration.EmailQueue (IsActive);
GO


/***************************************************************************************************
EmailHistory
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_EmailHistory_EmailQueueId
ON integration.EmailHistory (EmailQueueId);
GO

CREATE NONCLUSTERED INDEX IX_EmailHistory_DeliveryStatus
ON integration.EmailHistory (DeliveryStatus);
GO

CREATE NONCLUSTERED INDEX IX_EmailHistory_SentDateTime
ON integration.EmailHistory (SentDateTime);
GO

CREATE NONCLUSTERED INDEX IX_EmailHistory_IsActive
ON integration.EmailHistory (IsActive);
GO


/***************************************************************************************************
Notification
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_Notification_UserId
ON integration.Notification (UserId);
GO

CREATE NONCLUSTERED INDEX IX_Notification_NotificationType
ON integration.Notification (NotificationType);
GO

CREATE NONCLUSTERED INDEX IX_Notification_Priority
ON integration.Notification (Priority);
GO

CREATE NONCLUSTERED INDEX IX_Notification_IsRead
ON integration.Notification (IsRead);
GO

CREATE NONCLUSTERED INDEX IX_Notification_ExpiryDate
ON integration.Notification (ExpiryDate);
GO

CREATE NONCLUSTERED INDEX IX_Notification_IsActive
ON integration.Notification (IsActive);
GO


/***************************************************************************************************
AuditLog
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_AuditLog_UserId
ON integration.AuditLog (UserId);
GO

CREATE NONCLUSTERED INDEX IX_AuditLog_EntityName
ON integration.AuditLog (EntityName);
GO

CREATE NONCLUSTERED INDEX IX_AuditLog_EntityId
ON integration.AuditLog (EntityId);
GO

CREATE NONCLUSTERED INDEX IX_AuditLog_OperationType
ON integration.AuditLog (OperationType);
GO

CREATE NONCLUSTERED INDEX IX_AuditLog_ActivityDateTime
ON integration.AuditLog (ActivityDateTime);
GO

CREATE NONCLUSTERED INDEX IX_AuditLog_IsActive
ON integration.AuditLog (IsActive);
GO