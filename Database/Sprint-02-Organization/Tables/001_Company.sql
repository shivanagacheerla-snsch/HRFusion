/****************************************************************************************
 Table Name  : org.Company
 Description : Stores legal company information
 Author      : HRFusion
 Sprint      : Sprint-02 Organization
****************************************************************************************/

IF NOT EXISTS (SELECT 1
               FROM sys.schemas
               WHERE name = 'org')
BEGIN
    EXEC('CREATE SCHEMA org');
END
GO

IF OBJECT_ID('org.Company','U') IS NOT NULL
BEGIN
    DROP TABLE org.Company;
END
GO

CREATE TABLE org.Company
(
    CompanyId              INT IDENTITY(1,1) NOT NULL,

    CompanyCode            VARCHAR(20)       NOT NULL,
    CompanyName            NVARCHAR(200)     NOT NULL,
    LegalName              NVARCHAR(250)     NULL,

    RegistrationNumber     VARCHAR(50)       NULL,
    TaxNumber              VARCHAR(50)       NULL,

    CountryId              INT               NOT NULL,
    CurrencyId             INT               NOT NULL,

    Email                  VARCHAR(150)      NULL,
    Phone                  VARCHAR(30)       NULL,
    Website                VARCHAR(200)      NULL,
    LogoPath               NVARCHAR(500)     NULL,

    CreatedBy              VARCHAR(100)      NOT NULL
                                CONSTRAINT DF_Company_CreatedBy
                                DEFAULT (SUSER_SNAME()),

    CreatedDate            DATETIME2         NOT NULL
                                CONSTRAINT DF_Company_CreatedDate
                                DEFAULT (SYSDATETIME()),

    ModifiedBy             VARCHAR(100)      NULL,

    ModifiedDate           DATETIME2         NULL,

    IsActive               BIT               NOT NULL
                                CONSTRAINT DF_Company_IsActive
                                DEFAULT (1),

    CONSTRAINT PK_Company
        PRIMARY KEY CLUSTERED (CompanyId),

    CONSTRAINT UQ_Company_CompanyCode
        UNIQUE (CompanyCode),

    CONSTRAINT UQ_Company_CompanyName
        UNIQUE (CompanyName),

    CONSTRAINT FK_Company_Country
        FOREIGN KEY (CountryId)
        REFERENCES lookup.Country (CountryId),

    CONSTRAINT FK_Company_Currency
        FOREIGN KEY (CurrencyId)
        REFERENCES lookup.Currency (CurrencyId)
);
GO