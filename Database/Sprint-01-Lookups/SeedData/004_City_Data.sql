
INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'LKO','Lucknow',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='LKO'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KNU','Kanpur',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='KNU'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AGR','Agra',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='AGR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'VNS','Varanasi',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='VNS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'PRY','Prayagraj',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='PRY'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'NDA','Noida',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='NDA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GZB','Ghaziabad',7,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='GZB'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MRT','Meerut',8,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='MRT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JHS','Jhansi',9,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='JHS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ALG','Aligarh',10,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ALG'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BRL','Bareilly',11,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BRL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MTH','Mathura',12,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='MTH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GKP','Gorakhpur',13,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='GKP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AYD','Ayodhya',14,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='AYD'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MZP','Mirzapur',15,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='MZP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'NDL','New Delhi',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='DL'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='NDL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DEL','Delhi',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='DL'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DEL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DWK','Dwarka',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='DL'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DWK'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ROH','Rohini',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='DL'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ROH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SKT','Saket',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='DL'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SKT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GGN','Gurugram',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='GGN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'FBD','Faridabad',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='FBD'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'PNP','Panipat',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='PNP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AMB','Ambala',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='AMB'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KNL','Karnal',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='KNL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HSR','Hisar',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='HSR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RTK','Rohtak',7,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='RTK'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SNS','Sonipat',8,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SNS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ASR','Amritsar',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ASR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'LDH','Ludhiana',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='LDH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'PAT','Patiala',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='PAT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JAL','Jalandhar',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='JAL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BAT','Bathinda',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BAT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MGA','Moga',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='MGA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HSP','Hoshiarpur',7,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='HSP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'FZR','Firozpur',8,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='PB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='FZR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'PAT','Patna',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='PAT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GAY','Gaya',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='GAY'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MZF','Muzaffarpur',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='MZF'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BGP','Bhagalpur',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BGP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DBH','Darbhanga',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DBH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ARA','Arrah',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ARA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'PUN','Purnia',7,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='BR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='PUN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RNC','Ranchi',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JH'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='RNC'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JSR','Jamshedpur',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JH'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='JSR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DHN','Dhanbad',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JH'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DHN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BKR','Bokaro',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JH'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BKR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DGH','Deoghar',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JH'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DGH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HZB','Hazaribagh',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JH'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='HZB'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BBI','Bhubaneswar',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='OD'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BBI'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'CTC','Cuttack',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='OD'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='CTC'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RKL','Rourkela',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='OD'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='RKL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SBP','Sambalpur',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='OD'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SBP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'PURI','Puri',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='OD'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='PURI'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BLS','Balasore',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='OD'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BLS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'CCU','Kolkata',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='WB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='CCU'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HWH','Howrah',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='WB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='HWH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SLG','Siliguri',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='WB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SLG'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DGP','Durgapur',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='WB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DGP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ASN','Asansol',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='WB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ASN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KGP','Kharagpur',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='WB'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='KGP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GHY','Guwahati',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='AS'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='GHY'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SLC','Silchar',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='AS'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SLC'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DBR','Dibrugarh',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='AS'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DBR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JOR','Jorhat',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='AS'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='JOR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'TEZ','Tezpur',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='AS'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='TEZ'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SML','Shimla',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SML'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MND','Mandi',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='MND'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KUL','Kullu',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='KUL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DMS','Dharamshala',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DMS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SLN','Solan',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='HP'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SLN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DDN','Dehradun',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='DDN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HRD','Haridwar',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='HRD'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'NTL','Nainital',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='NTL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RKE','Roorkee',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='RKE'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HLD','Haldwani',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='UK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='HLD'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SXR','Srinagar',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SXR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JMU','Jammu',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='JMU'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ANT','Anantnag',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ANT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BRM','Baramulla',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='JK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='BRM'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'LEH','Leh',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='LA'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='LEH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KGL','Kargil',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='LA'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='KGL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SHL','Shillong',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='ML'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='SHL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'IMP','Imphal',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='MN'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='IMP'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AZL','Aizawl',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='MZ'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='AZL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KHM','Kohima',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='NL'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='KHM'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AGT','Agartala',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='TR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='AGT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ITA','Itanagar',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='AR'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='ITA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GTK','Gangtok',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='IN' AND s.StateCode='SK'
AND NOT EXISTS (
SELECT 1 FROM lookup.City ct
WHERE ct.StateId=s.StateId
AND ct.CityCode='GTK'
);


INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RUH','Riyadh',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='RUH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KHR','Al Kharj',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='KHR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DIR','Diriyah',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='DIR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DWD','Dawadmi',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='DWD'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MJM','Al Majmaah',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='MJM'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AFI','Afif',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='AFI'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ZLF','Zulfi',7,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='ZLF'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'QWY','Al Quwayiyah',8,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='RIY'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='QWY'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MKK','Makkah',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MKK'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='MKK'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JED','Jeddah',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MKK'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='JED'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'TIF','Taif',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MKK'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='TIF'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RBG','Rabigh',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MKK'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='RBG'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'LTH','Al Lith',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MKK'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='LTH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'QFD','Al Qunfudhah',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MKK'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='QFD'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DMM','Dammam',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='DMM'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KHO','Al Khobar',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='KHO'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DHR','Dhahran',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='DHR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'JUB','Jubail',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='JUB'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HOF','Al Hofuf',5,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='HOF'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'QTF','Qatif',6,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='QTF'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RTN','Ras Tanura',7,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='RTN'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ABQ','Abqaiq',8,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='EST'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='ABQ'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MED','Madinah',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MDN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='MED'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'YNB','Yanbu',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MDN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='YNB'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ULA','Al Ula',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MDN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='ULA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BDR','Badr',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='MDN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='BDR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'AHB','Abha',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='ASR'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='AHB'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'KMX','Khamis Mushait',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='ASR'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='KMX'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BSH','Bisha',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='ASR'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='BSH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'MHL','Muhayil',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='ASR'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='MHL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ELQ','Buraydah',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='QSM'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='ELQ'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'UZH','Unaizah',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='QSM'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='UZH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RAS','Ar Rass',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='QSM'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='RAS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HAS','Hail',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='HAL'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='HAS'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BQA','Baqaa',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='HAL'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='BQA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'TUU','Tabuk',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='TAB'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='TUU'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DBA','Duba',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='TAB'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='DBA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'UML','Umluj',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='TAB'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='UML'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'HQL','Haql',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='TAB'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='HQL'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'GIZ','Jazan',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JZN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='GIZ'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SBY','Sabya',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JZN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='SBY'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ABA','Abu Arish',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JZN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='ABA'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SMT','Samtah',4,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JZN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='SMT'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'EAM','Najran',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='NRN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='EAM'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SHR','Sharurah',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='NRN'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='SHR'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'ABH','Al Bahah',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='BAH'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='ABH'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'BLJ','Baljurashi',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='BAH'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='BLJ'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'SAK','Sakaka',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JWF'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='SAK'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'QRY','Qurayyat',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JWF'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='QRY'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'DAJ','Dumat Al Jandal',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='JWF'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='DAJ'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RAE','Arar',1,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='NBS'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='RAE'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'RAF','Rafha',2,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='NBS'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='RAF'
);

INSERT INTO lookup.City(StateId,CityCode,CityName,DisplayOrder,IsActive)
SELECT s.StateId,'TRF','Turaif',3,1
FROM lookup.State s
JOIN lookup.Country c ON c.CountryId=s.CountryId
WHERE c.CountryCode='SA'
  AND s.StateCode='NBS'
AND NOT EXISTS(
 SELECT 1 FROM lookup.City ct
 WHERE ct.StateId=s.StateId
   AND ct.CityCode='TRF'
);


