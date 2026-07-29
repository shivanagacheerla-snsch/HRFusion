CREATE NONCLUSTERED INDEX IX_ContactType_Name
ON lookup.ContactType(ContactTypeName);
GO

CREATE NONCLUSTERED INDEX IX_ContactType_IsActive
ON lookup.ContactType(IsActive);
GO

CREATE NONCLUSTERED INDEX IX_ContactType_DisplayOrder
ON lookup.ContactType(DisplayOrder);
GO