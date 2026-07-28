CREATE TABLE lookup.Currency
(
    CurrencyId INT IDENTITY(1,1) NOT NULL,

    CurrencyCode VARCHAR(3) NOT NULL,

    CurrencyName NVARCHAR(100) NOT NULL,

    CurrencySymbol NVARCHAR(10) NOT NULL,

    DecimalPlaces TINYINT NOT NULL,

    DisplayOrder INT NOT NULL
        CONSTRAINT DF_Currency_DisplayOrder DEFAULT(1),

    IsActive BIT NOT NULL
        CONSTRAINT DF_Currency_IsActive DEFAULT(1),

    CreatedDate DATETIME2 NOT NULL
        CONSTRAINT DF_Currency_CreatedDate DEFAULT(SYSDATETIME()),

    CONSTRAINT PK_Currency
        PRIMARY KEY CLUSTERED (CurrencyId),

    CONSTRAINT UQ_Currency_CurrencyCode
        UNIQUE (CurrencyCode),

    CONSTRAINT UQ_Currency_CurrencyName
        UNIQUE (CurrencyName)
);