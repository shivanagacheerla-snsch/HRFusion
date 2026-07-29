ALTER TABLE leave.LeaveApplication
ADD LeaveTypeId INT NOT NULL;
GO

ALTER TABLE leave.LeaveEncashment
ADD CurrencyId INT NOT NULL;
GO