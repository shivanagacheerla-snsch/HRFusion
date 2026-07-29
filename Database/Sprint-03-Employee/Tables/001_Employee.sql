CREATE TABLE hr.Employee
(
    EmployeeId                  INT IDENTITY(1,1) NOT NULL,
    EmployeeCode                VARCHAR(20) NOT NULL,

    FirstName                   VARCHAR(100) NOT NULL,
    MiddleName                  VARCHAR(100) NULL,
    LastName                    VARCHAR(100) NOT NULL,

    GenderId                    INT NOT NULL,
    DateOfBirth                 DATE NOT NULL,
    MaritalStatusId             INT NULL,
    BloodGroupId                INT NULL,
    NationalityId               INT NOT NULL,
    ReligionId                  INT NULL,

    CompanyId                   INT NOT NULL,
    BusinessUnitId              INT NULL,
    BranchId                    INT NOT NULL,
    DepartmentId                INT NOT NULL,
    DesignationId               INT NOT NULL,
    GradeId                     INT NULL,
    WorkLocationId              INT NOT NULL,

    ManagerId                   INT NULL,

    EmploymentTypeId            INT NOT NULL,
    EmploymentStatusId          INT NOT NULL,

    JoiningDate                 DATE NOT NULL,
    ConfirmationDate            DATE NULL,
    ProbationEndDate            DATE NULL,
    ResignationDate             DATE NULL,
    RelievingDate               DATE NULL,

    OfficialEmail               VARCHAR(200) NOT NULL,
    OfficialMobile              VARCHAR(20) NULL,

    ProfilePhotoPath            VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_Employee_IsActive DEFAULT (1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_Employee_CreatedDate DEFAULT (SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_Employee
        PRIMARY KEY CLUSTERED (EmployeeId),

    CONSTRAINT UQ_Employee_EmployeeCode
        UNIQUE (EmployeeCode),

    CONSTRAINT UQ_Employee_OfficialEmail
        UNIQUE (OfficialEmail)
);
GO