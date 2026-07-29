SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
Company -> Country
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_Company_Country'
)
BEGIN
    ALTER TABLE org.Company
    ADD CONSTRAINT FK_Company_Country
    FOREIGN KEY (CountryId)
    REFERENCES lookup.Country(CountryId);
END
GO

/***************************************************************************************************
Company -> Currency
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_Company_Currency'
)
BEGIN
    ALTER TABLE org.Company
    ADD CONSTRAINT FK_Company_Currency
    FOREIGN KEY (CurrencyId)
    REFERENCES lookup.Currency(CurrencyId);
END
GO

/***************************************************************************************************
BusinessUnit -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_BusinessUnit_Company'
)
BEGIN
    ALTER TABLE org.BusinessUnit
    ADD CONSTRAINT FK_BusinessUnit_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
Branch -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_Branch_Company'
)
BEGIN
    ALTER TABLE org.Branch
    ADD CONSTRAINT FK_Branch_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
Department -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_Department_Company'
)
BEGIN
    ALTER TABLE org.Department
    ADD CONSTRAINT FK_Department_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
Designation -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_Designation_Company'
)
BEGIN
    ALTER TABLE org.Designation
    ADD CONSTRAINT FK_Designation_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
Grade -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_Grade_Company'
)
BEGIN
    ALTER TABLE org.Grade
    ADD CONSTRAINT FK_Grade_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
WorkLocation -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_WorkLocation_Company'
)
BEGIN
    ALTER TABLE org.WorkLocation
    ADD CONSTRAINT FK_WorkLocation_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO

/***************************************************************************************************
CostCenter -> Company
****************************************************************************************************/
IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_CostCenter_Company'
)
BEGIN
    ALTER TABLE org.CostCenter
    ADD CONSTRAINT FK_CostCenter_Company
    FOREIGN KEY (CompanyId)
    REFERENCES org.Company(CompanyId);
END
GO