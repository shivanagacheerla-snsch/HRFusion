IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Company_IsActive' AND object_id=OBJECT_ID('org.Company'))
CREATE INDEX IX_Company_IsActive ON org.Company(IsActive);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Company_CountryId' AND object_id=OBJECT_ID('org.Company'))
CREATE INDEX IX_Company_CountryId ON org.Company(CountryId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Company_CurrencyId' AND object_id=OBJECT_ID('org.Company'))
CREATE INDEX IX_Company_CurrencyId ON org.Company(CurrencyId);

-- BUSINESS UNIT
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_BusinessUnit_CompanyId' AND object_id=OBJECT_ID('org.BusinessUnit'))
CREATE INDEX IX_BusinessUnit_CompanyId ON org.BusinessUnit(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_BusinessUnit_IsActive' AND object_id=OBJECT_ID('org.BusinessUnit'))
CREATE INDEX IX_BusinessUnit_IsActive ON org.BusinessUnit(IsActive);

-- BRANCH
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Branch_CompanyId' AND object_id=OBJECT_ID('org.Branch'))
CREATE INDEX IX_Branch_CompanyId ON org.Branch(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Branch_IsActive' AND object_id=OBJECT_ID('org.Branch'))
CREATE INDEX IX_Branch_IsActive ON org.Branch(IsActive);

-- DEPARTMENT
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Department_CompanyId' AND object_id=OBJECT_ID('org.Department'))
CREATE INDEX IX_Department_CompanyId ON org.Department(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Department_IsActive' AND object_id=OBJECT_ID('org.Department'))
CREATE INDEX IX_Department_IsActive ON org.Department(IsActive);

-- DESIGNATION
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Designation_CompanyId' AND object_id=OBJECT_ID('org.Designation'))
CREATE INDEX IX_Designation_CompanyId ON org.Designation(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Designation_IsActive' AND object_id=OBJECT_ID('org.Designation'))
CREATE INDEX IX_Designation_IsActive ON org.Designation(IsActive);

-- GRADE
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Grade_CompanyId' AND object_id=OBJECT_ID('org.Grade'))
CREATE INDEX IX_Grade_CompanyId ON org.Grade(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_Grade_IsActive' AND object_id=OBJECT_ID('org.Grade'))
CREATE INDEX IX_Grade_IsActive ON org.Grade(IsActive);

-- COST CENTER
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_CostCenter_CompanyId' AND object_id=OBJECT_ID('org.CostCenter'))
CREATE INDEX IX_CostCenter_CompanyId ON org.CostCenter(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_CostCenter_IsActive' AND object_id=OBJECT_ID('org.CostCenter'))
CREATE INDEX IX_CostCenter_IsActive ON org.CostCenter(IsActive);

-- WORK LOCATION
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_WorkLocation_CompanyId' AND object_id=OBJECT_ID('org.WorkLocation'))
CREATE INDEX IX_WorkLocation_CompanyId ON org.WorkLocation(CompanyId);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_WorkLocation_IsActive' AND object_id=OBJECT_ID('org.WorkLocation'))
CREATE INDEX IX_WorkLocation_IsActive ON org.WorkLocation(IsActive);