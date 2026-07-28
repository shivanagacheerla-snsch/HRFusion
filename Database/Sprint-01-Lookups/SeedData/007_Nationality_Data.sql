SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='IND')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('IND',N'Indian',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='SAU')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('SAU',N'Saudi',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='USA')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('USA',N'American',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='GBR')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('GBR',N'British',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='PAK')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('PAK',N'Pakistani',5,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='EGY')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('EGY',N'Egyptian',6,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='NPL')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('NPL',N'Nepalese',7,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Nationality WHERE NationalityCode='BGD')
INSERT INTO lookup.Nationality(NationalityCode,NationalityName,DisplayOrder,IsActive) VALUES('BGD',N'Bangladeshi',8,1);
GO
