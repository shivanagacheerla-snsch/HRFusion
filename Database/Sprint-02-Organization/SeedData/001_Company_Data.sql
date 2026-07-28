/****************************************************************************************
 Seed Data : Company
****************************************************************************************/

INSERT INTO org.Company
(
    CompanyCode,
    CompanyName,
    LegalName,
    RegistrationNumber,
    TaxNumber,
    CountryId,
    CurrencyId,
    Email,
    Phone,
    Website
)
SELECT
    'TOSHFA',
    'Toshfa Technologies Pvt Ltd',
    'Toshfa Technologies Private Limited',
    'REG-100001',
    'GST-100001',
    C.CountryId,
    CU.CurrencyId,
    'info@toshfa.com',
    '+91-40-40000000',
    'https://www.toshfa.com'
FROM lookup.Country C
INNER JOIN lookup.Currency CU
    ON CU.CurrencyCode = 'INR'
WHERE C.CountryCode = 'IN';

GO

INSERT INTO org.Company
(
    CompanyCode,
    CompanyName,
    LegalName,
    RegistrationNumber,
    TaxNumber,
    CountryId,
    CurrencyId,
    Email,
    Phone,
    Website
)
SELECT
    'SE',
    'Saudi Enaya Cooperative Insurance',
    'Saudi Enaya Cooperative Insurance Company',
    'REG-200001',
    'VAT-200001',
    C.CountryId,
    CU.CurrencyId,
    'info@saudienaya.com',
    '+966-11-0000000',
    'https://www.saudienaya.com'
FROM lookup.Country C
INNER JOIN lookup.Currency CU
    ON CU.CurrencyCode = 'SAR'
WHERE C.CountryCode = 'SA';
GO