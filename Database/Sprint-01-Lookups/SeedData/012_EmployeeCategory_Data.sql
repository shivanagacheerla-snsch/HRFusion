SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.EmployeeCategory WHERE EmployeeCategoryCode='STF')
INSERT INTO lookup.EmployeeCategory(EmployeeCategoryCode,EmployeeCategoryName,DisplayOrder,IsActive) VALUES('STF',N'Staff',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmployeeCategory WHERE EmployeeCategoryCode='SUP')
INSERT INTO lookup.EmployeeCategory(EmployeeCategoryCode,EmployeeCategoryName,DisplayOrder,IsActive) VALUES('SUP',N'Supervisor',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmployeeCategory WHERE EmployeeCategoryCode='MGR')
INSERT INTO lookup.EmployeeCategory(EmployeeCategoryCode,EmployeeCategoryName,DisplayOrder,IsActive) VALUES('MGR',N'Manager',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmployeeCategory WHERE EmployeeCategoryCode='EXE')
INSERT INTO lookup.EmployeeCategory(EmployeeCategoryCode,EmployeeCategoryName,DisplayOrder,IsActive) VALUES('EXE',N'Executive',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.EmployeeCategory WHERE EmployeeCategoryCode='DIR')
INSERT INTO lookup.EmployeeCategory(EmployeeCategoryCode,EmployeeCategoryName,DisplayOrder,IsActive) VALUES('DIR',N'Director',5,1);
GO
