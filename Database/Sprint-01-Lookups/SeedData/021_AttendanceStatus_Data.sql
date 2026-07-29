INSERT INTO lookup.AttendanceStatus
(
    AttendanceStatusCode,
    AttendanceStatusName,
    Description,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('PRESENT', 'Present', 'Employee is present', 1, 1, 'SYSTEM'),
('ABSENT',  'Absent', 'Employee is absent', 2, 1, 'SYSTEM'),
('HALFDAY', 'Half Day', 'Employee worked half day', 3, 1, 'SYSTEM'),
('LEAVE',   'Leave', 'Employee is on approved leave', 4, 1, 'SYSTEM'),
('HOLIDAY', 'Holiday', 'Company holiday', 5, 1, 'SYSTEM'),
('WEEKEND', 'Weekend', 'Weekly off', 6, 1, 'SYSTEM'),
('WFH',     'Work From Home', 'Employee worked remotely', 7, 1, 'SYSTEM'),
('OD',      'On Duty', 'Employee is on official duty', 8, 1, 'SYSTEM');
GO