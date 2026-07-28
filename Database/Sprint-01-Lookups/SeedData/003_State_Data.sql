INSERT INTO lookup.State
(
    CountryId,
    StateCode,
    StateName,
    DisplayOrder
)
SELECT CountryId,'AP','Andhra Pradesh',1
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'AR','Arunachal Pradesh',2
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'AS','Assam',3
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'BR','Bihar',4
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'CG','Chhattisgarh',5
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'GA','Goa',6
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'GJ','Gujarat',7
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'HR','Haryana',8
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'HP','Himachal Pradesh',9
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'JH','Jharkhand',10
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'KA','Karnataka',11
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'KL','Kerala',12
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'MP','Madhya Pradesh',13
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'MH','Maharashtra',14
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'MN','Manipur',15
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'ML','Meghalaya',16
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'MZ','Mizoram',17
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'NL','Nagaland',18
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'OD','Odisha',19
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'PB','Punjab',20
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'RJ','Rajasthan',21
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'SK','Sikkim',22
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'TN','Tamil Nadu',23
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'TG','Telangana',24
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'TR','Tripura',25
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'UP','Uttar Pradesh',26
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'UK','Uttarakhand',27
FROM lookup.Country
WHERE CountryCode='IN'

UNION ALL
SELECT CountryId,'WB','West Bengal',28
FROM lookup.Country
WHERE CountryCode='IN';



-- SAUDI ARABIA

INSERT INTO lookup.State
(
    CountryId,
    StateCode,
    StateName,
    DisplayOrder
)
SELECT CountryId,'RIY','Riyadh',1
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'MKK','Makkah',2
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'MAD','Madinah',3
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'QAS','Al Qassim',4
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'EP','Eastern Province',5
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'ASR','Asir',6
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'TBK','Tabuk',7
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'HAI','Hail',8
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'JAZ','Jazan',9
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'NAJ','Najran',10
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'BAH','Al Bahah',11
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'JOF','Al Jawf',12
FROM lookup.Country
WHERE CountryCode='SA'

UNION ALL
SELECT CountryId,'NBS','Northern Borders',13
FROM lookup.Country
WHERE CountryCode='SA';



-- UNITED STATES

INSERT INTO lookup.State
(
    CountryId,
    StateCode,
    StateName,
    DisplayOrder
)
SELECT CountryId,'CA','California',1
FROM lookup.Country
WHERE CountryCode='US'

UNION ALL
SELECT CountryId,'TX','Texas',2
FROM lookup.Country
WHERE CountryCode='US'

UNION ALL
SELECT CountryId,'FL','Florida',3
FROM lookup.Country
WHERE CountryCode='US'

UNION ALL
SELECT CountryId,'NY','New York',4
FROM lookup.Country
WHERE CountryCode='US'

UNION ALL
SELECT CountryId,'IL','Illinois',5
FROM lookup.Country
WHERE CountryCode='US';



