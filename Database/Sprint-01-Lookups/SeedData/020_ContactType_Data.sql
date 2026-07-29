INSERT INTO lookup.ContactType
(
    ContactTypeCode,
    ContactTypeName,
    Description,
    DisplayOrder,
    IsActive,
    CreatedBy
)
VALUES
('MOBILE','Mobile Number','Primary Mobile Number',1,1,'SYSTEM'),
('HOME','Home Phone','Residential Contact Number',2,1,'SYSTEM'),
('OFFICE','Office Phone','Office Contact Number',3,1,'SYSTEM'),
('EMAIL','Email Address','Primary Email Address',4,1,'SYSTEM'),
('FAX','Fax Number','Fax Contact',5,1,'SYSTEM'),
('OTHER','Other','Other Contact Type',6,1,'SYSTEM');
GO