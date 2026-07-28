CREATE TABLE lookup.State
(
    StateId INT IDENTITY(1,1) NOT NULL,

    CountryId INT NOT NULL,

    StateCode VARCHAR(10) NOT NULL,

    StateName NVARCHAR(100) NOT NULL,

    DisplayOrder INT NOT NULL
        CONSTRAINT DF_State_DisplayOrder
        DEFAULT(1),

    IsActive BIT NOT NULL
        CONSTRAINT DF_State_IsActive
        DEFAULT(1),

    CreatedDate DATETIME2 NOT NULL
        CONSTRAINT DF_State_CreatedDate
        DEFAULT(SYSDATETIME()),

    CONSTRAINT PK_State
        PRIMARY KEY CLUSTERED(StateId),

    CONSTRAINT FK_State_Country
        FOREIGN KEY (CountryId)
        REFERENCES lookup.Country(CountryId),

    CONSTRAINT UQ_State_Country_StateName
        UNIQUE (CountryId, StateName),

    CONSTRAINT UQ_State_Country_StateCode
        UNIQUE (CountryId, StateCode)
);