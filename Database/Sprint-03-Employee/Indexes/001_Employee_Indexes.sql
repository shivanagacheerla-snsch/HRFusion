IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_CompanyId')
CREATE INDEX IX_Employee_CompanyId
ON hr.Employee (CompanyId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_BusinessUnitId')
CREATE INDEX IX_Employee_BusinessUnitId
ON hr.Employee (BusinessUnitId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_BranchId')
CREATE INDEX IX_Employee_BranchId
ON hr.Employee (BranchId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_DepartmentId')
CREATE INDEX IX_Employee_DepartmentId
ON hr.Employee (DepartmentId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_DesignationId')
CREATE INDEX IX_Employee_DesignationId
ON hr.Employee (DesignationId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_GradeId')
CREATE INDEX IX_Employee_GradeId
ON hr.Employee (GradeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_WorkLocationId')
CREATE INDEX IX_Employee_WorkLocationId
ON hr.Employee (WorkLocationId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Employee_ManagerId')
CREATE INDEX IX_Employee_ManagerId
ON hr.Employee (ManagerId);
GO