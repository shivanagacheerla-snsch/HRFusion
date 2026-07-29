SET NOCOUNT ON;
GO

/*==============================================================
  LEAVE POLICY
==============================================================*/

IF NOT EXISTS
(
    SELECT 1
    FROM leave.LeavePolicy
    WHERE PolicyName = 'Annual Leave Policy'
)
BEGIN

    INSERT INTO leave.LeavePolicy
    (
        CompanyId,
        LeaveTypeId,
        PolicyName,
        AnnualEntitlementDays,
        MaximumCarryForwardDays,
        MaximumConsecutiveDays,
        MinimumServiceMonths,
        IsCarryForwardAllowed,
        IsEncashmentAllowed,
        IsHalfDayAllowed,
        IsAttachmentRequired,
        EffectiveFrom,
        EffectiveTo,
        Remarks,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        1,
        1,
        'Annual Leave Policy',
        30,
        10,
        30,
        12,
        1,
        1,
        1,
        0,
        '2027-01-01',
        NULL,
        'Default Annual Leave Policy',
        1,
        'SYSTEM'
    );

END
GO


IF NOT EXISTS
(
    SELECT 1
    FROM leave.LeavePolicy
    WHERE PolicyName = 'Sick Leave Policy'
)
BEGIN

    INSERT INTO leave.LeavePolicy
    (
        CompanyId,
        LeaveTypeId,
        PolicyName,
        AnnualEntitlementDays,
        MaximumCarryForwardDays,
        MaximumConsecutiveDays,
        MinimumServiceMonths,
        IsCarryForwardAllowed,
        IsEncashmentAllowed,
        IsHalfDayAllowed,
        IsAttachmentRequired,
        EffectiveFrom,
        EffectiveTo,
        Remarks,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        1,
        2,
        'Sick Leave Policy',
        15,
        0,
        30,
        0,
        0,
        0,
        1,
        1,
        '2027-01-01',
        NULL,
        'Default Sick Leave Policy',
        1,
        'SYSTEM'
    );

END
GO


IF NOT EXISTS
(
    SELECT 1
    FROM leave.LeavePolicy
    WHERE PolicyName = 'Casual Leave Policy'
)
BEGIN

    INSERT INTO leave.LeavePolicy
    (
        CompanyId,
        LeaveTypeId,
        PolicyName,
        AnnualEntitlementDays,
        MaximumCarryForwardDays,
        MaximumConsecutiveDays,
        MinimumServiceMonths,
        IsCarryForwardAllowed,
        IsEncashmentAllowed,
        IsHalfDayAllowed,
        IsAttachmentRequired,
        EffectiveFrom,
        EffectiveTo,
        Remarks,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        1,
        3,
        'Casual Leave Policy',
        7,
        0,
        5,
        0,
        0,
        0,
        1,
        0,
        '2027-01-01',
        NULL,
        'Default Casual Leave Policy',
        1,
        'SYSTEM'
    );

END
GO


IF NOT EXISTS
(
    SELECT 1
    FROM leave.LeavePolicy
    WHERE PolicyName = 'Maternity Leave Policy'
)
BEGIN

    INSERT INTO leave.LeavePolicy
    (
        CompanyId,
        LeaveTypeId,
        PolicyName,
        AnnualEntitlementDays,
        MaximumCarryForwardDays,
        MaximumConsecutiveDays,
        MinimumServiceMonths,
        IsCarryForwardAllowed,
        IsEncashmentAllowed,
        IsHalfDayAllowed,
        IsAttachmentRequired,
        EffectiveFrom,
        EffectiveTo,
        Remarks,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        1,
        4,
        'Maternity Leave Policy',
        180,
        0,
        180,
        0,
        0,
        0,
        0,
        0,
        '2027-01-01',
        NULL,
        'Default Maternity Leave Policy',
        1,
        'SYSTEM'
    );

END
GO


IF NOT EXISTS
(
    SELECT 1
    FROM leave.LeavePolicy
    WHERE PolicyName = 'Paternity Leave Policy'
)
BEGIN

    INSERT INTO leave.LeavePolicy
    (
        CompanyId,
        LeaveTypeId,
        PolicyName,
        AnnualEntitlementDays,
        MaximumCarryForwardDays,
        MaximumConsecutiveDays,
        MinimumServiceMonths,
        IsCarryForwardAllowed,
        IsEncashmentAllowed,
        IsHalfDayAllowed,
        IsAttachmentRequired,
        EffectiveFrom,
        EffectiveTo,
        Remarks,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        1,
        5,
        'Paternity Leave Policy',
        10,
        0,
        10,
        0,
        0,
        0,
        1,
        0,
        '2027-01-01',
        NULL,
        'Default Paternity Leave Policy',
        1,
        'SYSTEM'
    );

END
GO