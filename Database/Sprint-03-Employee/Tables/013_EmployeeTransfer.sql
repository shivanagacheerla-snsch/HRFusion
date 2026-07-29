CREATE TABLE hr.EmployeeTransfer
(
    EmployeeTransferId          INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    PreviousBranchId            INT NOT NULL,
    NewBranchId                 INT NOT NULL,

    PreviousDepartmentId        INT NOT NULL,
    NewDepartmentId             INT NOT NULL,

    PreviousManagerId           INT NULL,
    NewManagerId                INT NULL,

    PreviousWorkLocationId      INT NULL,
    NewWorkLocationId           INT NULL,

    TransferDate                DATE NOT NULL,

    Reason                      VARCHAR(500) NULL,

    ApprovedBy                  INT NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeeTransfer_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeeTransfer_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeeTransfer
        PRIMARY KEY CLUSTERED(EmployeeTransferId)
);
GO