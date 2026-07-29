ALTER TABLE leave.LeavePolicy
ADD CONSTRAINT FK_LeavePolicy_LeaveType
FOREIGN KEY (LeaveTypeId)
REFERENCES lookup.LeaveType(LeaveTypeId);
GO

ALTER TABLE leave.LeaveApplication
ADD CONSTRAINT FK_LeaveApplication_LeaveType
FOREIGN KEY (LeaveTypeId)
REFERENCES lookup.LeaveType(LeaveTypeId);
GO