SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
User
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_User_EmployeeId
ON security.[User] (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_User_IsActive
ON security.[User] (IsActive);
GO

CREATE NONCLUSTERED INDEX IX_User_IsLocked
ON security.[User] (IsLocked);
GO

CREATE NONCLUSTERED INDEX IX_User_LastLoginDate
ON security.[User] (LastLoginDate);
GO


/***************************************************************************************************
Role
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_Role_IsActive
ON security.Role (IsActive);
GO

CREATE NONCLUSTERED INDEX IX_Role_IsSystemRole
ON security.Role (IsSystemRole);
GO


/***************************************************************************************************
UserRole
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_UserRole_UserId
ON security.UserRole (UserId);
GO

CREATE NONCLUSTERED INDEX IX_UserRole_RoleId
ON security.UserRole (RoleId);
GO

CREATE NONCLUSTERED INDEX IX_UserRole_IsDefaultRole
ON security.UserRole (IsDefaultRole);
GO

CREATE NONCLUSTERED INDEX IX_UserRole_IsActive
ON security.UserRole (IsActive);
GO

CREATE NONCLUSTERED INDEX IX_UserRole_EffectiveFrom
ON security.UserRole (EffectiveFrom);
GO


/***************************************************************************************************
Permission
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_Permission_ModuleName
ON security.Permission (ModuleName);
GO

CREATE NONCLUSTERED INDEX IX_Permission_IsActive
ON security.Permission (IsActive);
GO

CREATE NONCLUSTERED INDEX IX_Permission_IsSystemPermission
ON security.Permission (IsSystemPermission);
GO


/***************************************************************************************************
RolePermission
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_RolePermission_RoleId
ON security.RolePermission (RoleId);
GO

CREATE NONCLUSTERED INDEX IX_RolePermission_PermissionId
ON security.RolePermission (PermissionId);
GO

CREATE NONCLUSTERED INDEX IX_RolePermission_IsActive
ON security.RolePermission (IsActive);
GO


/*************************************** ************************************************************
LoginHistory
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_LoginHistory_UserId
ON security.LoginHistory (UserId);
GO

CREATE NONCLUSTERED INDEX IX_LoginHistory_LoginDateTime
ON security.LoginHistory (LoginDateTime);
GO

CREATE NONCLUSTERED INDEX IX_LoginHistory_LoginStatus
ON security.LoginHistory (LoginStatus);
GO


/***************************************************************************************************
PasswordHistory
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_PasswordHistory_UserId
ON security.PasswordHistory (UserId);
GO

CREATE NONCLUSTERED INDEX IX_PasswordHistory_ChangedBy
ON security.PasswordHistory (ChangedBy);
GO

CREATE NONCLUSTERED INDEX IX_PasswordHistory_PasswordChangedDate
ON security.PasswordHistory (PasswordChangedDate);
GO

CREATE NONCLUSTERED INDEX IX_PasswordHistory_IsActive
ON security.PasswordHistory (IsActive);
GO


/***************************************************************************************************
UserSession
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_UserSession_UserId
ON security.UserSession (UserId);
GO

CREATE NONCLUSTERED INDEX IX_UserSession_LoginHistoryId
ON security.UserSession (LoginHistoryId);
GO

CREATE NONCLUSTERED INDEX IX_UserSession_SessionStatus
ON security.UserSession (SessionStatus);
GO

CREATE NONCLUSTERED INDEX IX_UserSession_SessionExpiryDateTime
ON security.UserSession (SessionExpiryDateTime);
GO

CREATE NONCLUSTERED INDEX IX_UserSession_LastActivityDateTime
ON security.UserSession (LastActivityDateTime);
GO

CREATE NONCLUSTERED INDEX IX_UserSession_IsActive
ON security.UserSession (IsActive);
GO