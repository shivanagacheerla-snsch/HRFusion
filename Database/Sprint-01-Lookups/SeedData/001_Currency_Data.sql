SET IDENTITY_INSERT lookup.Currency ON;

INSERT INTO lookup.Currency
(
    CurrencyId,
    CurrencyCode,
    CurrencyName,
    CurrencySymbol,
    DecimalPlaces,
    DisplayOrder,
    IsActive
)
VALUES
(1,'INR','Indian Rupee','₹',2,1,1),
(2,'USD','US Dollar','$',2,2,1),
(3,'SAR','Saudi Riyal','﷼',2,3,1),
(4,'EUR','Euro','€',2,4,1),
(5,'GBP','British Pound Sterling','£',2,5,1),
(6,'AED','UAE Dirham','د.إ',2,6,1),
(7,'JPY','Japanese Yen','¥',0,7,1),
(8,'CAD','Canadian Dollar','$',2,8,1),
(9,'AUD','Australian Dollar','$',2,9,1),
(10,'CHF','Swiss Franc','CHF',2,10,1);

SET IDENTITY_INSERT lookup.Currency OFF;