CREATE TABLE hr.EmployeeAddress
(
    EmployeeAddressId           INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    AddressTypeId               INT NOT NULL,

    AddressLine1                VARCHAR(200) NOT NULL,
    AddressLine2                VARCHAR(200) NULL,

    CityId                      INT NOT NULL,
    StateId                     INT NOT NULL,
    CountryId                   INT NOT NULL,

    PostalCode                  VARCHAR(20) NULL,

    IsPrimary                   BIT NOT NULL
        CONSTRAINT DF_EmployeeAddress_IsPrimary DEFAULT (0),

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeAddress_IsActive DEFAULT (1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeAddress_CreatedDate DEFAULT (SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeAddress
        PRIMARY KEY CLUSTERED (EmployeeAddressId)
);
GO