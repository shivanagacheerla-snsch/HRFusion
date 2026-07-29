SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/*==============================================================
  PayComponent
==============================================================*/

CREATE NONCLUSTERED INDEX IX_PayComponent_ComponentCode
ON payroll.PayComponent (ComponentCode);
GO

CREATE NONCLUSTERED INDEX IX_PayComponent_ComponentType
ON payroll.PayComponent (ComponentType);
GO

CREATE NONCLUSTERED INDEX IX_PayComponent_IsActive
ON payroll.PayComponent (IsActive);
GO


/*==============================================================
  SalaryStructure
==============================================================*/

CREATE NONCLUSTERED INDEX IX_SalaryStructure_StructureCode
ON payroll.SalaryStructure (StructureCode);
GO

CREATE NONCLUSTERED INDEX IX_SalaryStructure_EffectiveFrom
ON payroll.SalaryStructure (EffectiveFrom);
GO

CREATE NONCLUSTERED INDEX IX_SalaryStructure_IsActive
ON payroll.SalaryStructure (IsActive);
GO


/*==============================================================
  SalaryStructureDetail
==============================================================*/

CREATE NONCLUSTERED INDEX IX_SalaryStructureDetail_SalaryStructureId
ON payroll.SalaryStructureDetail (SalaryStructureId);
GO

CREATE NONCLUSTERED INDEX IX_SalaryStructureDetail_PayComponentId
ON payroll.SalaryStructureDetail (PayComponentId);
GO

CREATE NONCLUSTERED INDEX IX_SalaryStructureDetail_IsActive
ON payroll.SalaryStructureDetail (IsActive);
GO


/*==============================================================
  EmployeeSalary
==============================================================*/

CREATE NONCLUSTERED INDEX IX_EmployeeSalary_EmployeeId
ON payroll.EmployeeSalary (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeSalary_SalaryStructureId
ON payroll.EmployeeSalary (SalaryStructureId);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeSalary_CurrencyId
ON payroll.EmployeeSalary (CurrencyId);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeSalary_EffectiveFrom
ON payroll.EmployeeSalary (EffectiveFrom);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeSalary_IsCurrent
ON payroll.EmployeeSalary (IsCurrent);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeSalary_IsActive
ON payroll.EmployeeSalary (IsActive);
GO


/*==============================================================
  Payroll
==============================================================*/

CREATE NONCLUSTERED INDEX IX_Payroll_EmployeeId
ON payroll.Payroll (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_Payroll_EmployeeSalaryId
ON payroll.Payroll (EmployeeSalaryId);
GO

CREATE NONCLUSTERED INDEX IX_Payroll_MonthYear
ON payroll.Payroll (PayrollYear, PayrollMonth);
GO

CREATE NONCLUSTERED INDEX IX_Payroll_Status
ON payroll.Payroll (PayrollStatus);
GO

CREATE NONCLUSTERED INDEX IX_Payroll_PaidDate
ON payroll.Payroll (PaidDate);
GO

CREATE NONCLUSTERED INDEX IX_Payroll_IsActive
ON payroll.Payroll (IsActive);
GO


/*==============================================================
  PayrollDetail
==============================================================*/

CREATE NONCLUSTERED INDEX IX_PayrollDetail_PayrollId
ON payroll.PayrollDetail (PayrollId);
GO

CREATE NONCLUSTERED INDEX IX_PayrollDetail_PayComponentId
ON payroll.PayrollDetail (PayComponentId);
GO

CREATE NONCLUSTERED INDEX IX_PayrollDetail_IsActive
ON payroll.PayrollDetail (IsActive);
GO


/*==============================================================
  Payslip
==============================================================*/

CREATE NONCLUSTERED INDEX IX_Payslip_PayrollId
ON payroll.Payslip (PayrollId);
GO

CREATE NONCLUSTERED INDEX IX_Payslip_PayslipNumber
ON payroll.Payslip (PayslipNumber);
GO

CREATE NONCLUSTERED INDEX IX_Payslip_EmailSent
ON payroll.Payslip (EmailSent);
GO

CREATE NONCLUSTERED INDEX IX_Payslip_IsActive
ON payroll.Payslip (IsActive);
GO


/*==============================================================
  PayrollAdjustment
==============================================================*/

CREATE NONCLUSTERED INDEX IX_PayrollAdjustment_EmployeeId
ON payroll.PayrollAdjustment (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_PayrollAdjustment_PayrollId
ON payroll.PayrollAdjustment (PayrollId);
GO

CREATE NONCLUSTERED INDEX IX_PayrollAdjustment_PayComponentId
ON payroll.PayrollAdjustment (PayComponentId);
GO

CREATE NONCLUSTERED INDEX IX_PayrollAdjustment_AdjustmentDate
ON payroll.PayrollAdjustment (AdjustmentDate);
GO

CREATE NONCLUSTERED INDEX IX_PayrollAdjustment_IsProcessed
ON payroll.PayrollAdjustment (IsProcessed);
GO

CREATE NONCLUSTERED INDEX IX_PayrollAdjustment_IsActive
ON payroll.PayrollAdjustment (IsActive);
GO