SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
User
***************************************************************************************************/

ALTER TABLE security.[User]
ADD CONSTRAINT FK_User_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO


/***************************************************************************************************
UserRole
***************************************************************************************************/

ALTER TABLE security.UserRole
ADD CONSTRAINT FK_UserRole_User
FOREIGN KEY (UserId)
REFERENCES security.[User](UserId);
GO

ALTER TABLE security.UserRole
ADD CONSTRAINT FK_UserRole_Role
FOREIGN KEY (RoleId)
REFERENCES security.Role(RoleId);
GO


/***************************************************************************************************
RolePermission
***************************************************************************************************/

ALTER TABLE security.RolePermission
ADD CONSTRAINT FK_RolePermission_Role
FOREIGN KEY (RoleId)
REFERENCES security.Role(RoleId);
GO

ALTER TABLE security.RolePermission
ADD CONSTRAINT FK_RolePermission_Permission
FOREIGN KEY (PermissionId)
REFERENCES security.Permission(PermissionId);
GO


/***************************************************************************************************
LoginHistory
***************************************************************************************************/

ALTER TABLE security.LoginHistory
ADD CONSTRAINT FK_LoginHistory_User
FOREIGN KEY (UserId)
REFERENCES security.[User](UserId);
GO


/***************************************************************************************************
PasswordHistory
***************************************************************************************************/

ALTER TABLE security.PasswordHistory
ADD CONSTRAINT FK_PasswordHistory_User
FOREIGN KEY (UserId)
REFERENCES security.[User](UserId);
GO

ALTER TABLE security.PasswordHistory
ADD CONSTRAINT FK_PasswordHistory_ChangedBy
FOREIGN KEY (ChangedBy)
REFERENCES security.[User](UserId);
GO


/***************************************************************************************************
UserSession
***************************************************************************************************/

ALTER TABLE security.UserSession
ADD CONSTRAINT FK_UserSession_User
FOREIGN KEY (UserId)
REFERENCES security.[User](UserId);
GO

ALTER TABLE security.UserSession
ADD CONSTRAINT FK_UserSession_LoginHistory
FOREIGN KEY (LoginHistoryId)
REFERENCES security.LoginHistory(LoginHistoryId);
GO