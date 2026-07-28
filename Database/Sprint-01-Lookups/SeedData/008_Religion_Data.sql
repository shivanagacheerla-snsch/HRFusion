SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='HIN')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('HIN',N'Hinduism',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='ISL')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('ISL',N'Islam',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='CHR')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('CHR',N'Christianity',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='SIK')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('SIK',N'Sikhism',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='BUD')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('BUD',N'Buddhism',5,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='JAI')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('JAI',N'Jainism',6,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Religion WHERE ReligionCode='OTH')
INSERT INTO lookup.Religion(ReligionCode,ReligionName,DisplayOrder,IsActive) VALUES('OTH',N'Other',7,1);
GO
