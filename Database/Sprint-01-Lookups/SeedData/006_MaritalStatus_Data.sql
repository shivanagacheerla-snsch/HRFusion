SET NOCOUNT ON;
IF NOT EXISTS(SELECT 1 FROM lookup.MaritalStatus WHERE MaritalStatusCode='S')
INSERT INTO lookup.MaritalStatus(MaritalStatusCode,MaritalStatusName,DisplayOrder,IsActive) VALUES('S',N'Single',1,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.MaritalStatus WHERE MaritalStatusCode='M')
INSERT INTO lookup.MaritalStatus(MaritalStatusCode,MaritalStatusName,DisplayOrder,IsActive) VALUES('M',N'Married',2,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.MaritalStatus WHERE MaritalStatusCode='D')
INSERT INTO lookup.MaritalStatus(MaritalStatusCode,MaritalStatusName,DisplayOrder,IsActive) VALUES('D',N'Divorced',3,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.MaritalStatus WHERE MaritalStatusCode='W')
INSERT INTO lookup.MaritalStatus(MaritalStatusCode,MaritalStatusName,DisplayOrder,IsActive) VALUES('W',N'Widowed',4,1);
GO
IF NOT EXISTS(SELECT 1 FROM lookup.MaritalStatus WHERE MaritalStatusCode='SEP')
INSERT INTO lookup.MaritalStatus(MaritalStatusCode,MaritalStatusName,DisplayOrder,IsActive) VALUES('SEP',N'Separated',5,1);
GO
