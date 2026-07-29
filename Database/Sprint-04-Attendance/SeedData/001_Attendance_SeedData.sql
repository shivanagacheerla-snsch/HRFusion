SET NOCOUNT ON;
GO

/*==============================================================
  SHIFT
==============================================================*/

IF NOT EXISTS (SELECT 1 FROM attendance.Shift WHERE ShiftCode = 'GENERAL')
BEGIN
    INSERT INTO attendance.Shift
    (
        ShiftCode,
        ShiftName,
        ShiftTypeId,
        StartTime,
        EndTime,
        BreakDurationMinutes,
        WorkingHours,
        GraceInMinutes,
        GraceOutMinutes,
        MinimumHalfDayHours,
        MinimumFullDayHours,
        IsNightShift,
        CrossDayShift,
        OvertimeAllowed,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'GENERAL',
        'General Shift',
        1,
        '09:00',
        '18:00',
        60,
        8.00,
        15,
        15,
        4.00,
        8.00,
        0,
        0,
        1,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM attendance.Shift WHERE ShiftCode = 'MORNING')
BEGIN
    INSERT INTO attendance.Shift
    (
        ShiftCode,
        ShiftName,
        ShiftTypeId,
        StartTime,
        EndTime,
        BreakDurationMinutes,
        WorkingHours,
        GraceInMinutes,
        GraceOutMinutes,
        MinimumHalfDayHours,
        MinimumFullDayHours,
        IsNightShift,
        CrossDayShift,
        OvertimeAllowed,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'MORNING',
        'Morning Shift',
        2,
        '06:00',
        '15:00',
        60,
        8.00,
        10,
        10,
        4.00,
        8.00,
        0,
        0,
        1,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM attendance.Shift WHERE ShiftCode = 'EVENING')
BEGIN
    INSERT INTO attendance.Shift
    (
        ShiftCode,
        ShiftName,
        ShiftTypeId,
        StartTime,
        EndTime,
        BreakDurationMinutes,
        WorkingHours,
        GraceInMinutes,
        GraceOutMinutes,
        MinimumHalfDayHours,
        MinimumFullDayHours,
        IsNightShift,
        CrossDayShift,
        OvertimeAllowed,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'EVENING',
        'Evening Shift',
        3,
        '14:00',
        '23:00',
        60,
        8.00,
        10,
        10,
        4.00,
        8.00,
        0,
        0,
        1,
        1,
        'SYSTEM'
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM attendance.Shift WHERE ShiftCode = 'NIGHT')
BEGIN
    INSERT INTO attendance.Shift
    (
        ShiftCode,
        ShiftName,
        ShiftTypeId,
        StartTime,
        EndTime,
        BreakDurationMinutes,
        WorkingHours,
        GraceInMinutes,
        GraceOutMinutes,
        MinimumHalfDayHours,
        MinimumFullDayHours,
        IsNightShift,
        CrossDayShift,
        OvertimeAllowed,
        IsActive,
        CreatedBy
    )
    VALUES
    (
        'NIGHT',
        'Night Shift',
        4,
        '22:00',
        '07:00',
        60,
        8.00,
        10,
        10,
        4.00,
        8.00,
        1,
        1,
        1,
        1,
        'SYSTEM'
    );
END
GO