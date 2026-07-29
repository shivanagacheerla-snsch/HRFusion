SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
EmployeePromotion
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeePromotion_Employee')
BEGIN
    ALTER TABLE hr.EmployeePromotion
    ADD CONSTRAINT FK_EmployeePromotion_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeePromotion_PreviousDesignation')
BEGIN
    ALTER TABLE hr.EmployeePromotion
    ADD CONSTRAINT FK_EmployeePromotion_PreviousDesignation
    FOREIGN KEY (PreviousDesignationId)
    REFERENCES org.Designation(DesignationId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeePromotion_NewDesignation')
BEGIN
    ALTER TABLE hr.EmployeePromotion
    ADD CONSTRAINT FK_EmployeePromotion_NewDesignation
    FOREIGN KEY (NewDesignationId)
    REFERENCES org.Designation(DesignationId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeePromotion_PreviousGrade')
BEGIN
    ALTER TABLE hr.EmployeePromotion
    ADD CONSTRAINT FK_EmployeePromotion_PreviousGrade
    FOREIGN KEY (PreviousGradeId)
    REFERENCES org.Grade(GradeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeePromotion_NewGrade')
BEGIN
    ALTER TABLE hr.EmployeePromotion
    ADD CONSTRAINT FK_EmployeePromotion_NewGrade
    FOREIGN KEY (NewGradeId)
    REFERENCES org.Grade(GradeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeePromotion_ApprovedBy')
BEGIN
    ALTER TABLE hr.EmployeePromotion
    ADD CONSTRAINT FK_EmployeePromotion_ApprovedBy
    FOREIGN KEY (ApprovedBy)
    REFERENCES hr.Employee(EmployeeId);
END
GO

/***************************************************************************************************
EmployeeTransfer
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_Employee')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_PreviousBranch')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_PreviousBranch
    FOREIGN KEY (PreviousBranchId)
    REFERENCES org.Branch(BranchId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_NewBranch')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_NewBranch
    FOREIGN KEY (NewBranchId)
    REFERENCES org.Branch(BranchId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_PreviousDepartment')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_PreviousDepartment
    FOREIGN KEY (PreviousDepartmentId)
    REFERENCES org.Department(DepartmentId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_NewDepartment')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_NewDepartment
    FOREIGN KEY (NewDepartmentId)
    REFERENCES org.Department(DepartmentId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_PreviousManager')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_PreviousManager
    FOREIGN KEY (PreviousManagerId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_NewManager')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_NewManager
    FOREIGN KEY (NewManagerId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_PreviousWorkLocation')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_PreviousWorkLocation
    FOREIGN KEY (PreviousWorkLocationId)
    REFERENCES org.WorkLocation(WorkLocationId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_NewWorkLocation')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_NewWorkLocation
    FOREIGN KEY (NewWorkLocationId)
    REFERENCES org.WorkLocation(WorkLocationId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeTransfer_ApprovedBy')
BEGIN
    ALTER TABLE hr.EmployeeTransfer
    ADD CONSTRAINT FK_EmployeeTransfer_ApprovedBy
    FOREIGN KEY (ApprovedBy)
    REFERENCES hr.Employee(EmployeeId);
END
GO

/***************************************************************************************************
EmployeeSalary
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeSalary_Employee')
BEGIN
    ALTER TABLE hr.EmployeeSalary
    ADD CONSTRAINT FK_EmployeeSalary_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeSalary_Currency')
BEGIN
    ALTER TABLE hr.EmployeeSalary
    ADD CONSTRAINT FK_EmployeeSalary_Currency
    FOREIGN KEY (CurrencyId)
    REFERENCES lookup.Currency(CurrencyId);
END
GO