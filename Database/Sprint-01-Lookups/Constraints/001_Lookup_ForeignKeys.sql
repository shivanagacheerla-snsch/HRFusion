/*==============================================================
  Lookup Module - Foreign Keys
==============================================================*/

---------------------------------------------------------------
-- State -> Country
---------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_State_Country'
)
BEGIN
    ALTER TABLE lookup.State
    ADD CONSTRAINT FK_State_Country
        FOREIGN KEY (CountryId)
        REFERENCES lookup.Country (CountryId);
END;
GO

---------------------------------------------------------------
-- City -> State
---------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_City_State'
)
BEGIN
    ALTER TABLE lookup.City
    ADD CONSTRAINT FK_City_State
        FOREIGN KEY (StateId)
        REFERENCES lookup.State (StateId);
END;
GO