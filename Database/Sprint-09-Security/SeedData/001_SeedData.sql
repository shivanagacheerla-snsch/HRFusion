SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
Role
***************************************************************************************************/

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='ADMIN')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('ADMIN','Administrator','System Administrator',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='HR_MGR')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('HR_MGR','HR Manager','Human Resources Manager',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='HR_EXEC')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('HR_EXEC','HR Executive','Human Resources Executive',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='PAYROLL_MGR')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('PAYROLL_MGR','Payroll Manager','Payroll Manager',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='PAYROLL_EXEC')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('PAYROLL_EXEC','Payroll Executive','Payroll Executive',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='RECRUITER')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('RECRUITER','Recruiter','Recruitment Team',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='DEPT_MGR')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('DEPT_MGR','Department Manager','Department Manager',1,1,'SYSTEM');
END
GO

IF NOT EXISTS (SELECT 1 FROM security.Role WHERE RoleCode='EMPLOYEE')
BEGIN
    INSERT INTO security.Role
    (
        RoleCode,
        RoleName,
        RoleDescription,
        IsSystemRole,
        IsActive,
        CreatedBy
    )
    VALUES
    ('EMPLOYEE','Employee','Employee Login',1,1,'SYSTEM');
END
GO


/***************************************************************************************************
Permission
***************************************************************************************************/

INSERT INTO security.Permission
(
    PermissionCode,
    PermissionName,
    ModuleName,
    IsSystemPermission,
    IsActive,
    CreatedBy
)
SELECT *
FROM
(
VALUES

('EMPLOYEE_VIEW','View Employee','HR',1,1,'SYSTEM'),
('EMPLOYEE_CREATE','Create Employee','HR',1,1,'SYSTEM'),
('EMPLOYEE_EDIT','Edit Employee','HR',1,1,'SYSTEM'),
('EMPLOYEE_DELETE','Delete Employee','HR',1,1,'SYSTEM'),

('DEPARTMENT_VIEW','View Department','ORGANIZATION',1,1,'SYSTEM'),
('DEPARTMENT_CREATE','Create Department','ORGANIZATION',1,1,'SYSTEM'),
('DEPARTMENT_EDIT','Edit Department','ORGANIZATION',1,1,'SYSTEM'),

('LEAVE_VIEW','View Leave','LEAVE',1,1,'SYSTEM'),
('LEAVE_APPLY','Apply Leave','LEAVE',1,1,'SYSTEM'),
('LEAVE_APPROVE','Approve Leave','LEAVE',1,1,'SYSTEM'),

('PAYROLL_VIEW','View Payroll','PAYROLL',1,1,'SYSTEM'),
('PAYROLL_PROCESS','Process Payroll','PAYROLL',1,1,'SYSTEM'),

('ATTENDANCE_VIEW','View Attendance','ATTENDANCE',1,1,'SYSTEM'),
('ATTENDANCE_EDIT','Edit Attendance','ATTENDANCE',1,1,'SYSTEM'),

('USER_MANAGE','Manage Users','SECURITY',1,1,'SYSTEM'),
('ROLE_MANAGE','Manage Roles','SECURITY',1,1,'SYSTEM'),
('PERMISSION_MANAGE','Manage Permissions','SECURITY',1,1,'SYSTEM'),

('RECRUITMENT_VIEW','View Recruitment','RECRUITMENT',1,1,'SYSTEM'),
('PERFORMANCE_VIEW','View Performance','PERFORMANCE',1,1,'SYSTEM'),
('ASSET_VIEW','View Assets','ASSET',1,1,'SYSTEM')

) AS P
(
PermissionCode,
PermissionName,
ModuleName,
IsSystemPermission,
IsActive,
CreatedBy
)
WHERE NOT EXISTS
(
    SELECT 1
    FROM security.Permission X
    WHERE X.PermissionCode=P.PermissionCode
);
GO


PRINT '=====================================================';
PRINT 'Security Seed Data Completed Successfully';
PRINT '=====================================================';
GO