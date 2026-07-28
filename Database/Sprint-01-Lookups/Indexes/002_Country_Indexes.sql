/*==============================================================
  Table  : lookup.Country
==============================================================*/

-- Country Code
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_Country_CountryCode'
      AND object_id=OBJECT_ID('lookup.Country')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_Country_CountryCode
    ON lookup.Country(CountryCode);
END
GO

-- Country Name
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_Country_CountryName'
      AND object_id=OBJECT_ID('lookup.Country')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_Country_CountryName
    ON lookup.Country(CountryName);
END
GO

-- Foreign Key Lookup
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_Country_CurrencyId'
      AND object_id=OBJECT_ID('lookup.Country')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Country_CurrencyId
    ON lookup.Country(CurrencyId);
END
GO