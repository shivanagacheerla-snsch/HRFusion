INSERT INTO lookup.Qualification
(
    QualificationCode,
    QualificationName,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('SSC',      'SSC',                       1,1,'SYSTEM'),
('INTER',    'Intermediate',              2,1,'SYSTEM'),
('DIP',      'Diploma',                   3,1,'SYSTEM'),
('BTECH',    'Bachelor of Technology',    4,1,'SYSTEM'),
('BE',       'Bachelor of Engineering',   5,1,'SYSTEM'),
('BSC',      'Bachelor of Science',       6,1,'SYSTEM'),
('BCOM',     'Bachelor of Commerce',      7,1,'SYSTEM'),
('BA',       'Bachelor of Arts',          8,1,'SYSTEM'),
('BCA',      'Bachelor of Computer Applications',9,1,'SYSTEM'),
('MTECH',    'Master of Technology',     10,1,'SYSTEM'),
('ME',       'Master of Engineering',    11,1,'SYSTEM'),
('MSC',      'Master of Science',        12,1,'SYSTEM'),
('MCOM',     'Master of Commerce',       13,1,'SYSTEM'),
('MCA',      'Master of Computer Applications',14,1,'SYSTEM'),
('MBA',      'Master of Business Administration',15,1,'SYSTEM'),
('MBBS',     'Bachelor of Medicine & Bachelor of Surgery',16,1,'SYSTEM'),
('MD',       'Doctor of Medicine',       17,1,'SYSTEM'),
('PHD',      'Doctor of Philosophy',     18,1,'SYSTEM'),
('OTHER',    'Other',                    99,1,'SYSTEM');
GO