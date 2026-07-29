SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
Employee -> Gender
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Gender')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Gender
    FOREIGN KEY (GenderId)
    REFERENCES lookup.Gender(GenderId);
END
GO

/***************************************************************************************************
Employee -> MaritalStatus
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_MaritalStatus')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_MaritalStatus
    FOREIGN KEY (MaritalStatusId)
    REFERENCES lookup.MaritalStatus(MaritalStatusId);
END
GO

/***************************************************************************************************
Employee -> BloodGroup
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_BloodGroup')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_BloodGroup
    FOREIGN KEY (BloodGroupId)
    REFERENCES lookup.BloodGroup(BloodGroupId);
END
GO

/***************************************************************************************************
Employee -> Nationality
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Nationality')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Nationality
    FOREIGN KEY (NationalityId)
    REFERENCES lookup.Nationality(NationalityId);
END
GO

/***************************************************************************************************
Employee -> Religion
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Religion')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Religion
    FOREIGN KEY (ReligionId)
    REFERENCES lookup.Religion(ReligionId);
END
GO

/***************************************************************************************************
Employee -> Company
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Company')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
Employee -> BusinessUnit
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_BusinessUnit')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_BusinessUnit
    FOREIGN KEY (BusinessUnitId)
    REFERENCES org.BusinessUnit(BusinessUnitId);
END
GO

/***************************************************************************************************
Employee -> Branch
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Branch')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Branch
    FOREIGN KEY (BranchId)
    REFERENCES org.Branch(BranchId);
END
GO

/***************************************************************************************************
Employee -> Department
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Department')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Department
    FOREIGN KEY (DepartmentId)
    REFERENCES org.Department(DepartmentId);
END
GO

/***************************************************************************************************
Employee -> Designation
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Designation')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Designation
    FOREIGN KEY (DesignationId)
    REFERENCES org.Designation(DesignationId);
END
GO

/***************************************************************************************************
Employee -> Grade
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Grade')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Grade
    FOREIGN KEY (GradeId)
    REFERENCES org.Grade(GradeId);
END
GO

/***************************************************************************************************
Employee -> WorkLocation
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_WorkLocation')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_WorkLocation
    FOREIGN KEY (WorkLocationId)
    REFERENCES org.WorkLocation(WorkLocationId);
END
GO

/***************************************************************************************************
Employee -> EmploymentType
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_EmploymentType')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_EmploymentType
    FOREIGN KEY (EmploymentTypeId)
    REFERENCES lookup.EmploymentType(EmploymentTypeId);
END
GO

/***************************************************************************************************
Employee -> EmploymentStatus
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_EmploymentStatus')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_EmploymentStatus
    FOREIGN KEY (EmploymentStatusId)
    REFERENCES lookup.EmploymentStatus(EmploymentStatusId);
END
GO

/***************************************************************************************************
Employee -> EmployeeCategory
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_EmployeeCategory')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_EmployeeCategory
    FOREIGN KEY (EmployeeCategoryId)
    REFERENCES lookup.EmployeeCategory(EmployeeCategoryId);
END
GO

/***************************************************************************************************
Employee -> JobType
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_JobType')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_JobType
    FOREIGN KEY (JobTypeId)
    REFERENCES lookup.JobType(JobTypeId);
END
GO

/***************************************************************************************************
Employee -> Manager (Self Reference)
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employee_Manager')
BEGIN
    ALTER TABLE hr.Employee
    ADD CONSTRAINT FK_Employee_Manager
    FOREIGN KEY (ManagerId)
    REFERENCES hr.Employee(EmployeeId);
END
GO