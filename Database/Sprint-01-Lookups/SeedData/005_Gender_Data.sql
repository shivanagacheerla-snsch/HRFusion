SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.Gender WHERE GenderCode='M')
INSERT INTO lookup.Gender(GenderCode,GenderName,DisplayOrder,IsActive) VALUES('M',N'Male',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Gender WHERE GenderCode='F')
INSERT INTO lookup.Gender(GenderCode,GenderName,DisplayOrder,IsActive) VALUES('F',N'Female',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Gender WHERE GenderCode='O')
INSERT INTO lookup.Gender(GenderCode,GenderName,DisplayOrder,IsActive) VALUES('O',N'Other',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.Gender WHERE GenderCode='N')
INSERT INTO lookup.Gender(GenderCode,GenderName,DisplayOrder,IsActive) VALUES('N',N'Prefer Not To Say',4,1);
GO
