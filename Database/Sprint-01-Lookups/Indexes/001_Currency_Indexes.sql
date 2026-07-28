/*==============================================================
  Table  : lookup.Currency
  Purpose: Performance Indexes
==============================================================*/

-- Currency Code (Search)
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Currency_CurrencyCode'
      AND object_id = OBJECT_ID('lookup.Currency')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_Currency_CurrencyCode
    ON lookup.Currency (CurrencyCode);
END
GO

-- Currency Name (Search)
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Currency_CurrencyName'
      AND object_id = OBJECT_ID('lookup.Currency')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_Currency_CurrencyName
    ON lookup.Currency (CurrencyName);
END
GO