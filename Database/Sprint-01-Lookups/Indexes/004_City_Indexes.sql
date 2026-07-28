/*==============================================================
  Table  : lookup.City
==============================================================*/

-- State Lookup
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_City_StateId'
      AND object_id=OBJECT_ID('lookup.City')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_City_StateId
    ON lookup.City(StateId);
END
GO

-- City Code
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_City_State_CityCode'
      AND object_id=OBJECT_ID('lookup.City')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_City_State_CityCode
    ON lookup.City(StateId,CityCode);
END
GO

-- City Name
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name='IX_City_State_CityName'
      AND object_id=OBJECT_ID('lookup.City')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX IX_City_State_CityName
    ON lookup.City(StateId,CityName);
END
GO