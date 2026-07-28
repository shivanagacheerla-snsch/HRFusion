CREATE TABLE lookup.Country
(
    CountryId INT IDENTITY(1,1) NOT NULL,

    CountryCode CHAR(2) NOT NULL,

    CountryCode3 CHAR(3) NOT NULL,

    CountryName NVARCHAR(100) NOT NULL,

    CurrencyId INT NOT NULL,

    DialingCode VARCHAR(10) NOT NULL,

    DisplayOrder INT NOT NULL
        CONSTRAINT DF_Country_DisplayOrder
        DEFAULT(1),

    IsActive BIT NOT NULL
        CONSTRAINT DF_Country_IsActive
        DEFAULT(1),

    CreatedDate DATETIME2 NOT NULL
        CONSTRAINT DF_Country_CreatedDate
        DEFAULT(SYSDATETIME()),

    CONSTRAINT PK_Country
        PRIMARY KEY CLUSTERED (CountryId),

    CONSTRAINT UQ_Country_CountryCode
        UNIQUE (CountryCode),

    CONSTRAINT UQ_Country_CountryCode3
        UNIQUE (CountryCode3),

    CONSTRAINT UQ_Country_CountryName
        UNIQUE (CountryName),

    CONSTRAINT FK_Country_Currency
        FOREIGN KEY (CurrencyId)
        REFERENCES lookup.Currency(CurrencyId)
);


