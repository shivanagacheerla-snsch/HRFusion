CREATE TABLE hr.EmployeeCertification
(
    EmployeeCertificationId         INT IDENTITY(1,1) NOT NULL,

    EmployeeId                      INT NOT NULL,

    CertificationName               VARCHAR(250) NOT NULL,

    IssuingOrganization             VARCHAR(250) NOT NULL,

    CertificateNumber               VARCHAR(100) NULL,

    IssueDate                       DATE NULL,

    ExpiryDate                      DATE NULL,

    CertificatePath                 VARCHAR(500) NULL,

    IsActive                        BIT NOT NULL
        CONSTRAINT DF_EmployeeCertification_IsActive DEFAULT(1),

    CreatedBy                       INT NOT NULL,

    CreatedDate                     DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeCertification_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                      INT NULL,
    ModifiedDate                    DATETIME2 NULL,

    CONSTRAINT PK_EmployeeCertification
        PRIMARY KEY CLUSTERED(EmployeeCertificationId)
);
GO