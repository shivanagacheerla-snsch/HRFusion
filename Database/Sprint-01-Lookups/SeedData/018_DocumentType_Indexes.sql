INSERT INTO lookup.DocumentType
(
    DocumentTypeCode,
    DocumentTypeName,
    Description,
    DisplayOrder,
    CreatedBy
)
VALUES
('AADHAAR',        'Aadhaar Card',            'Government Identity Card',          1, 1),
('PAN',            'PAN Card',                'Permanent Account Number',          2, 1),
('PASSPORT',       'Passport',                'Passport',                          3, 1),
('DL',             'Driving License',         'Driving License',                   4, 1),
('VOTER',          'Voter ID',                'Election Identity Card',            5, 1),
('NATIONALID',     'National ID',             'National Identity Card',            6, 1),
('VISA',           'Visa',                    'Visa Document',                     7, 1),
('RESUME',         'Resume',                  'Resume / CV',                       8, 1),
('DEGREE',         'Degree Certificate',      'Degree Certificate',                9, 1),
('EXPERIENCE',     'Experience Certificate',  'Experience Certificate',           10, 1),
('CONTRACT',       'Employment Contract',     'Employment Contract',              11, 1),
('MEDICAL',        'Medical Certificate',     'Medical Fitness Certificate',      12, 1),
('OTHER',          'Other',                   'Other Supporting Documents',       13, 1);
GO