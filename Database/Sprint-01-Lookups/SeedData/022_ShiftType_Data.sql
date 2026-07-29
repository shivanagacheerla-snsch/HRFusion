INSERT INTO lookup.ShiftType
(
    ShiftTypeCode,
    ShiftTypeName,
    Description,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('GENERAL',   'General',   'Standard office shift',                 1, 1, 'SYSTEM'),
('MORNING',   'Morning',   'Morning shift',                         2, 1, 'SYSTEM'),
('EVENING',   'Evening',   'Evening shift',                         3, 1, 'SYSTEM'),
('NIGHT',     'Night',     'Night shift',                           4, 1, 'SYSTEM'),
('FLEXI',     'Flexible',  'Flexible working hours',                5, 1, 'SYSTEM'),
('ROTATION',  'Rotational','Rotational shift schedule',             6, 1, 'SYSTEM');
GO