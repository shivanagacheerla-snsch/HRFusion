/*==============================================================
  Table  : lookup.State
==============================================================*/

-- Country Lookup
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_State_CountryId'
      AND object_id=OBJECT_ID('lookup.State')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_State_CountryId
    ON lookup.State(CountryId);
END
GO

-- State Code
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_State_Country_StateCode'
      AND object_id=OBJECT_ID('lookup.State')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_State_Country_StateCode
    ON lookup.State(CountryId,StateCode);
END
GO

-- State Name
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_State_Country_StateName'
      AND object_id=OBJECT_ID('lookup.State')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_State_Country_StateName
    ON lookup.State(CountryId,StateName);
END
GO