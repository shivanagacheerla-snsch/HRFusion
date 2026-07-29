
INSERT INTO lookup.HolidayType
(
    HolidayTypeCode,
    HolidayTypeName,
    Description,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('NATIONAL', 'National Holiday', 'Government declared national holiday', 1, 1, 'SYSTEM'),
('FESTIVAL', 'Festival Holiday', 'Religious or festival holiday', 2, 1, 'SYSTEM'),
('COMPANY', 'Company Holiday', 'Company declared holiday', 3, 1, 'SYSTEM'),
('OPTIONAL', 'Optional Holiday', 'Optional holiday selected by employee', 4, 1, 'SYSTEM'),
('REGIONAL', 'Regional Holiday', 'Holiday applicable to a specific region or state', 5, 1, 'SYSTEM');
GO