SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/*==============================================================
  Leave Policy
==============================================================*/

CREATE NONCLUSTERED INDEX IX_LeavePolicy_CompanyId
ON leave.LeavePolicy (CompanyId);
GO

CREATE NONCLUSTERED INDEX IX_LeavePolicy_LeaveTypeId
ON leave.LeavePolicy (LeaveTypeId);
GO

CREATE NONCLUSTERED INDEX IX_LeavePolicy_EffectiveFrom
ON leave.LeavePolicy (EffectiveFrom);
GO

CREATE NONCLUSTERED INDEX IX_LeavePolicy_IsActive
ON leave.LeavePolicy (IsActive);
GO


/*==============================================================
  Leave Balance
==============================================================*/

CREATE NONCLUSTERED INDEX IX_LeaveBalance_EmployeeId
ON leave.LeaveBalance (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveBalance_LeavePolicyId
ON leave.LeaveBalance (LeavePolicyId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveBalance_LeaveYear
ON leave.LeaveBalance (LeaveYear);
GO

CREATE NONCLUSTERED INDEX IX_LeaveBalance_IsActive
ON leave.LeaveBalance (IsActive);
GO


/*==============================================================
  Leave Application
==============================================================*/

CREATE NONCLUSTERED INDEX IX_LeaveApplication_EmployeeId
ON leave.LeaveApplication (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_LeaveBalanceId
ON leave.LeaveApplication (LeaveBalanceId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_LeaveTypeId
ON leave.LeaveApplication (LeaveTypeId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_FromDate
ON leave.LeaveApplication (FromDate);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_ToDate
ON leave.LeaveApplication (ToDate);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_ApplicationStatus
ON leave.LeaveApplication (ApplicationStatus);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_AppliedDate
ON leave.LeaveApplication (AppliedDate);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApplication_IsActive
ON leave.LeaveApplication (IsActive);
GO


/*==============================================================
  Leave Approval History
==============================================================*/

CREATE NONCLUSTERED INDEX IX_LeaveApprovalHistory_LeaveApplicationId
ON leave.LeaveApprovalHistory (LeaveApplicationId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApprovalHistory_ActionTaken
ON leave.LeaveApprovalHistory (ActionTaken);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApprovalHistory_ActionDate
ON leave.LeaveApprovalHistory (ActionDate);
GO

CREATE NONCLUSTERED INDEX IX_LeaveApprovalHistory_IsActive
ON leave.LeaveApprovalHistory (IsActive);
GO


/*==============================================================
  Leave Encashment
==============================================================*/

CREATE NONCLUSTERED INDEX IX_LeaveEncashment_EmployeeId
ON leave.LeaveEncashment (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveEncashment_LeaveBalanceId
ON leave.LeaveEncashment (LeaveBalanceId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveEncashment_CurrencyId
ON leave.LeaveEncashment (CurrencyId);
GO

CREATE NONCLUSTERED INDEX IX_LeaveEncashment_EncashmentDate
ON leave.LeaveEncashment (EncashmentDate);
GO

CREATE NONCLUSTERED INDEX IX_LeaveEncashment_Status
ON leave.LeaveEncashment (Status);
GO

CREATE NONCLUSTERED INDEX IX_LeaveEncashment_IsActive
ON leave.LeaveEncashment (IsActive);
GO