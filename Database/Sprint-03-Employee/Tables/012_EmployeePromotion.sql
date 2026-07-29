CREATE TABLE hr.EmployeePromotion
(
    EmployeePromotionId         INT IDENTITY(1,1) NOT NULL,

    EmployeeId                  INT NOT NULL,

    PreviousDesignationId       INT NOT NULL,

    NewDesignationId            INT NOT NULL,

    PreviousGradeId             INT NULL,

    NewGradeId                  INT NULL,

    PromotionDate               DATE NOT NULL,

    Remarks                     VARCHAR(500) NULL,

    ApprovedBy                  INT NULL,

    IsActive                    BIT NOT NULL
        CONSTRAINT DF_EmployeePromotion_IsActive DEFAULT(1),

    CreatedBy                   INT NOT NULL,

    CreatedDate                 DATETIME2 NOT NULL
        CONSTRAINT DF_EmployeePromotion_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy                  INT NULL,
    ModifiedDate                DATETIME2 NULL,

    CONSTRAINT PK_EmployeePromotion
        PRIMARY KEY CLUSTERED(EmployeePromotionId)
);
GO