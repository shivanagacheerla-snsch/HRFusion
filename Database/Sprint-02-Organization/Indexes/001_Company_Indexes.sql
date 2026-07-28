/****************************************************************************************
 Indexes : Company
****************************************************************************************/

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_Company_CountryId'
      AND object_id=OBJECT_ID('org.Company')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Company_CountryId
        ON org.Company(CountryId);
END
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_Company_CurrencyId'
      AND object_id=OBJECT_ID('org.Company')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Company_CurrencyId
        ON org.Company(CurrencyId);
END
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_Company_IsActive'
      AND object_id=OBJECT_ID('org.Company')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Company_IsActive
        ON org.Company(IsActive);
END
GO