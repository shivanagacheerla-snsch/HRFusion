SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/*==============================================================
  SalaryStructureDetail
==============================================================*/

ALTER TABLE payroll.SalaryStructureDetail
ADD CONSTRAINT FK_SalaryStructureDetail_SalaryStructure
FOREIGN KEY (SalaryStructureId)
REFERENCES payroll.SalaryStructure (SalaryStructureId);
GO

ALTER TABLE payroll.SalaryStructureDetail
ADD CONSTRAINT FK_SalaryStructureDetail_PayComponent
FOREIGN KEY (PayComponentId)
REFERENCES payroll.PayComponent (PayComponentId);
GO


/*==============================================================
  EmployeeSalary
==============================================================*/

ALTER TABLE payroll.EmployeeSalary
ADD CONSTRAINT FK_EmployeeSalary_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee (EmployeeId);
GO

ALTER TABLE payroll.EmployeeSalary
ADD CONSTRAINT FK_EmployeeSalary_SalaryStructure
FOREIGN KEY (SalaryStructureId)
REFERENCES payroll.SalaryStructure (SalaryStructureId);
GO

ALTER TABLE payroll.EmployeeSalary
ADD CONSTRAINT FK_EmployeeSalary_Currency
FOREIGN KEY (CurrencyId)
REFERENCES lookup.Currency (CurrencyId);
GO


/*==============================================================
  Payroll
==============================================================*/

ALTER TABLE payroll.Payroll
ADD CONSTRAINT FK_Payroll_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee (EmployeeId);
GO

ALTER TABLE payroll.Payroll
ADD CONSTRAINT FK_Payroll_EmployeeSalary
FOREIGN KEY (EmployeeSalaryId)
REFERENCES payroll.EmployeeSalary (EmployeeSalaryId);
GO


/*==============================================================
  PayrollDetail
==============================================================*/

ALTER TABLE payroll.PayrollDetail
ADD CONSTRAINT FK_PayrollDetail_Payroll
FOREIGN KEY (PayrollId)
REFERENCES payroll.Payroll (PayrollId);
GO

ALTER TABLE payroll.PayrollDetail
ADD CONSTRAINT FK_PayrollDetail_PayComponent
FOREIGN KEY (PayComponentId)
REFERENCES payroll.PayComponent (PayComponentId);
GO


/*==============================================================
  Payslip
==============================================================*/

ALTER TABLE payroll.Payslip
ADD CONSTRAINT FK_Payslip_Payroll
FOREIGN KEY (PayrollId)
REFERENCES payroll.Payroll (PayrollId);
GO


/*==============================================================
  PayrollAdjustment
==============================================================*/

ALTER TABLE payroll.PayrollAdjustment
ADD CONSTRAINT FK_PayrollAdjustment_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee (EmployeeId);
GO

ALTER TABLE payroll.PayrollAdjustment
ADD CONSTRAINT FK_PayrollAdjustment_Payroll
FOREIGN KEY (PayrollId)
REFERENCES payroll.Payroll (PayrollId);
GO

ALTER TABLE payroll.PayrollAdjustment
ADD CONSTRAINT FK_PayrollAdjustment_PayComponent
FOREIGN KEY (PayComponentId)
REFERENCES payroll.PayComponent (PayComponentId);
GO