CREATE TABLE hr.EmployeeBank
(
    EmployeeBankId              INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    BankName                    VARCHAR(200) NOT NULL,
    BranchName                  VARCHAR(200) NULL,

    AccountHolderName           VARCHAR(200) NOT NULL,
    AccountNumber               VARCHAR(50) NOT NULL,

    AccountTypeId               INT NOT NULL,

    IFSCCode                    VARCHAR(20) NULL,
    SWIFTCode                   VARCHAR(20) NULL,

    IsPrimary                   BIT NOT NULL
        CONSTRAINT DF_EmployeeBank_IsPrimary DEFAULT(0),

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeBank_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeBank_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeBank
        PRIMARY KEY CLUSTERED(EmployeeBankId)
);
GO