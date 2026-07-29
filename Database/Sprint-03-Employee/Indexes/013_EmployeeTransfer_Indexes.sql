IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeTransfer_EmployeeId')
CREATE INDEX IX_EmployeeTransfer_EmployeeId
ON hr.EmployeeTransfer(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeTransfer_TransferDate')
CREATE INDEX IX_EmployeeTransfer_TransferDate
ON hr.EmployeeTransfer(TransferDate);
GO