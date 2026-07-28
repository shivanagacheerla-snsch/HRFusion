IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE name='IX_EmployeeCategory_Code' AND object_id=OBJECT_ID('lookup.EmployeeCategory'))
CREATE UNIQUE INDEX IX_EmployeeCategory_Code ON lookup.EmployeeCategory(EmployeeCategoryCode);
GO
