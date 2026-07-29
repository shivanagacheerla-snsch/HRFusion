INSERT INTO lookup.AddressType
(
    AddressTypeCode,
    AddressTypeName,
    Description,
    DisplayOrder,
    CreatedBy
)
VALUES
('PERM',  'Permanent', 'Permanent Address', 1, 1),
('CURR',  'Current',   'Current Address',   2, 1),
('OFF',   'Office',    'Office Address',    3, 1),
('EMERG', 'Emergency', 'Emergency Address', 4, 1);
GO