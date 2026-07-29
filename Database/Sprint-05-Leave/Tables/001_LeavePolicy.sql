SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE leave.LeavePolicy
(
    LeavePolicyId               INT IDENTITY(1,1) NOT NULL,

    CompanyId                   INT NOT NULL,

    LeaveTypeId                 INT NOT NULL,

    PolicyName                  VARCHAR(100) NOT NULL,

    AnnualEntitlementDays       DECIMAL(5,2) NOT NULL,

    MaximumCarryForwardDays     DECIMAL(5,2) NOT NULL DEFAULT(0),

    MaximumConsecutiveDays      DECIMAL(5,2) NULL,

    MinimumServiceMonths        INT NOT NULL DEFAULT(0),

    IsCarryForwardAllowed       BIT NOT NULL DEFAULT(0),

    IsEncashmentAllowed         BIT NOT NULL DEFAULT(0),

    IsHalfDayAllowed            BIT NOT NULL DEFAULT(1),

    IsAttachmentRequired        BIT NOT NULL DEFAULT(0),

    EffectiveFrom               DATE NOT NULL,

    EffectiveTo                 DATE NULL,

    Remarks                     VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_LeavePolicy
        PRIMARY KEY CLUSTERED (LeavePolicyId),

    CONSTRAINT CK_LeavePolicy_Entitlement
        CHECK (AnnualEntitlementDays >= 0),

    CONSTRAINT CK_LeavePolicy_CarryForward
        CHECK (MaximumCarryForwardDays >= 0),

    CONSTRAINT CK_LeavePolicy_MinimumService
        CHECK (MinimumServiceMonths >= 0),

    CONSTRAINT CK_LeavePolicy_EffectiveDates
        CHECK (EffectiveTo IS NULL OR EffectiveTo >= EffectiveFrom)
);
GO