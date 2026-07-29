SET NOCOUNT ON;
GO

/*==============================================================
  LEAVE TYPES
==============================================================*/

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'AL')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'AL',
        'Annual Leave',
        'Annual Leave',
        1,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'SL')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'SL',
        'Sick Leave',
        'Sick Leave',
        2,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'CL')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'CL',
        'Casual Leave',
        'Casual Leave',
        3,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'ML')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'ML',
        'Maternity Leave',
        'Maternity Leave',
        4,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'PL')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'PL',
        'Paternity Leave',
        'Paternity Leave',
        5,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'CO')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'CO',
        'Compensatory Off',
        'Compensatory Off',
        6,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM lookup.LeaveType WHERE LeaveTypeCode = 'LOP')
BEGIN
    INSERT INTO lookup.LeaveType
    (
        LeaveTypeCode,
        LeaveTypeName,
        Description,
        DisplayOrder,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'LOP',
        'Loss of Pay',
        'Loss of Pay',
        7,
        1,
        'SYSTEM'
    );
END
GO