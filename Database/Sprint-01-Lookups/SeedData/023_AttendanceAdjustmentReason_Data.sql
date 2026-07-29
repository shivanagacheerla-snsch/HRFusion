INSERT INTO lookup.AttendanceAdjustmentReason
(
    AdjustmentReasonCode,
    AdjustmentReasonName,
    Description,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('MISSEDIN',     'Missed Punch In',      'Employee forgot to punch in',                      1, 1, 'SYSTEM'),
('MISSEDOUT',    'Missed Punch Out',     'Employee forgot to punch out',                     2, 1, 'SYSTEM'),
('BIOMETRIC',    'Biometric Failure',    'Biometric device failure',                         3, 1, 'SYSTEM'),
('MANUAL',       'Manual Correction',    'Attendance corrected manually by HR',              4, 1, 'SYSTEM'),
('ONDUTY',       'On Duty',              'Employee was on official duty',                    5, 1, 'SYSTEM'),
('SYSTEMERROR',  'System Error',         'Attendance corrected due to system error',         6, 1, 'SYSTEM'),
('OTHER',        'Other',                'Other adjustment reason',                          7, 1, 'SYSTEM');
GO