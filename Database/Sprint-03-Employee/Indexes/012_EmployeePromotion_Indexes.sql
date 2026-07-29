IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeePromotion_EmployeeId')
CREATE INDEX IX_EmployeePromotion_EmployeeId
ON hr.EmployeePromotion(EmployeeId);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='IX_EmployeePromotion_PromotionDate')
CREATE INDEX IX_EmployeePromotion_PromotionDate
ON hr.EmployeePromotion(PromotionDate);
GO