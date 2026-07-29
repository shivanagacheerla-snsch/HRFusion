CREATE TABLE hr.EmployeeEmergencyContact
(
    EmployeeEmergencyContactId      INT IDENTITY(1,1) NOT NULL,

    EmployeeId                      INT NOT NULL,

    ContactName                     VARCHAR(200) NOT NULL,

    RelationshipId                  INT NOT NULL,

    MobileNumber                    VARCHAR(20) NOT NULL,

    AlternateMobileNumber           VARCHAR(20) NULL,

    EmailAddress                    VARCHAR(200) NULL,

    IsPrimary                       BIT NOT NULL
        CONSTRAINT DF_EmployeeEmergencyContact_IsPrimary DEFAULT (0),

    IsActive                        BIT NOT NULL
        CONSTRAINT DF_EmployeeEmergencyContact_IsActive DEFAULT (1),

    CreatedBy                       INT NOT NULL,

    CreatedDate                     DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeEmergencyContact_CreatedDate DEFAULT (SYSDATETIME()),

    ModifiedBy                      INT NULL,
    ModifiedDate                    DATETIME2 NULL,

    CONSTRAINT PK_EmployeeEmergencyContact
        PRIMARY KEY CLUSTERED (EmployeeEmergencyContactId)
);
GO