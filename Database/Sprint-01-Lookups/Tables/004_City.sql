CREATE TABLE lookup.City
(
    CityId INT IDENTITY(1,1) NOT NULL,

    StateId INT NOT NULL,

    CityCode VARCHAR(20) NOT NULL,

    CityName NVARCHAR(150) NOT NULL,

    PostalCode VARCHAR(20) NULL,

    DisplayOrder INT NOT NULL
        CONSTRAINT DF_City_DisplayOrder
        DEFAULT(1),

    IsActive BIT NOT NULL
        CONSTRAINT DF_City_IsActive
        DEFAULT(1),

    CreatedDate DATETIME2 NOT NULL
        CONSTRAINT DF_City_CreatedDate
        DEFAULT(SYSDATETIME()),

    CONSTRAINT PK_City
        PRIMARY KEY CLUSTERED (CityId),

    CONSTRAINT FK_City_State
        FOREIGN KEY (StateId)
        REFERENCES lookup.State(StateId),

    CONSTRAINT UQ_City_State_CityName
        UNIQUE (StateId, CityName),

    CONSTRAINT UQ_City_State_CityCode
        UNIQUE (StateId, CityCode)
);