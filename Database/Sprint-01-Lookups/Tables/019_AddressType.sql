CREATE TABLE lookup.AddressType
(
    AddressTypeId      INT IDENTITY(1,1) NOT NULL,

    AddressTypeCode    VARCHAR(20) NOT NULL,

    AddressTypeName    VARCHAR(100) NOT NULL,

    Description        VARCHAR(250) NULL,

    DisplayOrder       INT NOT NULL
        CONSTRAINT DF_AddressType_DisplayOrder DEFAULT(0),

    IsActive           BIT NOT NULL
        CONSTRAINT DF_AddressType_IsActive DEFAULT(1),

    CreatedBy          INT NOT NULL,

    CreatedDate        DATETIME2 NOT NULL
        CONSTRAINT DF_AddressType_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy         INT NULL,

    ModifiedDate       DATETIME2 NULL,

    CONSTRAINT PK_AddressType
        PRIMARY KEY CLUSTERED (AddressTypeId),

    CONSTRAINT UQ_AddressType_Code
        UNIQUE (AddressTypeCode),

    CONSTRAINT UQ_AddressType_Name
        UNIQUE (AddressTypeName)
);
GO