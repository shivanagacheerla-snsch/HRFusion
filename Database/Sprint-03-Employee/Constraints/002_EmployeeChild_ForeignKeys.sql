SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
EmployeeAddress
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeAddress_Employee')
BEGIN
    ALTER TABLE hr.EmployeeAddress
    ADD CONSTRAINT FK_EmployeeAddress_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeAddress_AddressType')
BEGIN
    ALTER TABLE hr.EmployeeAddress
    ADD CONSTRAINT FK_EmployeeAddress_AddressType
    FOREIGN KEY (AddressTypeId)
    REFERENCES lookup.AddressType(AddressTypeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeAddress_City')
BEGIN
    ALTER TABLE hr.EmployeeAddress
    ADD CONSTRAINT FK_EmployeeAddress_City
    FOREIGN KEY (CityId)
    REFERENCES lookup.City(CityId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeAddress_State')
BEGIN
    ALTER TABLE hr.EmployeeAddress
    ADD CONSTRAINT FK_EmployeeAddress_State
    FOREIGN KEY (StateId)
    REFERENCES lookup.State(StateId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeAddress_Country')
BEGIN
    ALTER TABLE hr.EmployeeAddress
    ADD CONSTRAINT FK_EmployeeAddress_Country
    FOREIGN KEY (CountryId)
    REFERENCES lookup.Country(CountryId);
END
GO

/***************************************************************************************************
EmployeeBank
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeBank_Employee')
BEGIN
    ALTER TABLE hr.EmployeeBank
    ADD CONSTRAINT FK_EmployeeBank_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeBank_AccountType')
BEGIN
    ALTER TABLE hr.EmployeeBank
    ADD CONSTRAINT FK_EmployeeBank_AccountType
    FOREIGN KEY (AccountTypeId)
    REFERENCES lookup.AccountType(AccountTypeId);
END
GO

/***************************************************************************************************
EmployeeCertification
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeCertification_Employee')
BEGIN
    ALTER TABLE hr.EmployeeCertification
    ADD CONSTRAINT FK_EmployeeCertification_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

/***************************************************************************************************
EmployeeContact
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeContact_Employee')
BEGIN
    ALTER TABLE hr.EmployeeContact
    ADD CONSTRAINT FK_EmployeeContact_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeContact_ContactType')
BEGIN
    ALTER TABLE hr.EmployeeContact
    ADD CONSTRAINT FK_EmployeeContact_ContactType
    FOREIGN KEY (ContactTypeId)
    REFERENCES lookup.ContactType(ContactTypeId);
END
GO

/***************************************************************************************************
EmployeeDependent
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeDependent_Employee')
BEGIN
    ALTER TABLE hr.EmployeeDependent
    ADD CONSTRAINT FK_EmployeeDependent_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeDependent_Relationship')
BEGIN
    ALTER TABLE hr.EmployeeDependent
    ADD CONSTRAINT FK_EmployeeDependent_Relationship
    FOREIGN KEY (RelationshipId)
    REFERENCES lookup.Relationship(RelationshipId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeDependent_Gender')
BEGIN
    ALTER TABLE hr.EmployeeDependent
    ADD CONSTRAINT FK_EmployeeDependent_Gender
    FOREIGN KEY (GenderId)
    REFERENCES lookup.Gender(GenderId);
END
GO

/***************************************************************************************************
EmployeeDocument
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeDocument_Employee')
BEGIN
    ALTER TABLE hr.EmployeeDocument
    ADD CONSTRAINT FK_EmployeeDocument_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeDocument_DocumentType')
BEGIN
    ALTER TABLE hr.EmployeeDocument
    ADD CONSTRAINT FK_EmployeeDocument_DocumentType
    FOREIGN KEY (DocumentTypeId)
    REFERENCES lookup.DocumentType(DocumentTypeId);
END
GO

/***************************************************************************************************
EmployeeEducation
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeEducation_Employee')
BEGIN
    ALTER TABLE hr.EmployeeEducation
    ADD CONSTRAINT FK_EmployeeEducation_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeEducation_EducationLevel')
BEGIN
    ALTER TABLE hr.EmployeeEducation
    ADD CONSTRAINT FK_EmployeeEducation_EducationLevel
    FOREIGN KEY (EducationLevelId)
    REFERENCES lookup.EducationLevel(EducationLevelId);
END
GO

/***************************************************************************************************
EmployeeEmergencyContact
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeEmergencyContact_Employee')
BEGIN
    ALTER TABLE hr.EmployeeEmergencyContact
    ADD CONSTRAINT FK_EmployeeEmergencyContact_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeEmergencyContact_Relationship')
BEGIN
    ALTER TABLE hr.EmployeeEmergencyContact
    ADD CONSTRAINT FK_EmployeeEmergencyContact_Relationship
    FOREIGN KEY (RelationshipId)
    REFERENCES lookup.Relationship(RelationshipId);
END
GO

/***************************************************************************************************
EmployeeExperience
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeExperience_Employee')
BEGIN
    ALTER TABLE hr.EmployeeExperience
    ADD CONSTRAINT FK_EmployeeExperience_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

/***************************************************************************************************
EmployeeSkill
****************************************************************************************************/
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeSkill_Employee')
BEGIN
    ALTER TABLE hr.EmployeeSkill
    ADD CONSTRAINT FK_EmployeeSkill_Employee
    FOREIGN KEY (EmployeeId)
    REFERENCES hr.Employee(EmployeeId);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_EmployeeSkill_SkillLevel')
BEGIN
    ALTER TABLE hr.EmployeeSkill
    ADD CONSTRAINT FK_EmployeeSkill_SkillLevel
    FOREIGN KEY (SkillLevelId)
    REFERENCES lookup.SkillLevel(SkillLevelId);
END
GO