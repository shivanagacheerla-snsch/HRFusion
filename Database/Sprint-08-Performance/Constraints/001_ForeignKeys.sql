SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
EmployeeGoal
***************************************************************************************************/

ALTER TABLE performance.EmployeeGoal
ADD CONSTRAINT FK_EmployeeGoal_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE performance.EmployeeGoal
ADD CONSTRAINT FK_EmployeeGoal_Goal
FOREIGN KEY (GoalId)
REFERENCES performance.Goal(GoalId);
GO

ALTER TABLE performance.EmployeeGoal
ADD CONSTRAINT FK_EmployeeGoal_AssignedBy
FOREIGN KEY (AssignedBy)
REFERENCES hr.Employee(EmployeeId);
GO


/***************************************************************************************************
PerformanceReview
***************************************************************************************************/

ALTER TABLE performance.PerformanceReview
ADD CONSTRAINT FK_PerformanceReview_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE performance.PerformanceReview
ADD CONSTRAINT FK_PerformanceReview_Reviewer
FOREIGN KEY (ReviewerId)
REFERENCES hr.Employee(EmployeeId);
GO


/***************************************************************************************************
PerformanceRating
***************************************************************************************************/

ALTER TABLE performance.PerformanceRating
ADD CONSTRAINT FK_PerformanceRating_PerformanceReview
FOREIGN KEY (PerformanceReviewId)
REFERENCES performance.PerformanceReview(PerformanceReviewId);
GO


/***************************************************************************************************
PerformanceFeedback
***************************************************************************************************/

ALTER TABLE performance.PerformanceFeedback
ADD CONSTRAINT FK_PerformanceFeedback_PerformanceReview
FOREIGN KEY (PerformanceReviewId)
REFERENCES performance.PerformanceReview(PerformanceReviewId);
GO


/***************************************************************************************************
TrainingPlan
***************************************************************************************************/

ALTER TABLE performance.TrainingPlan
ADD CONSTRAINT FK_TrainingPlan_PerformanceReview
FOREIGN KEY (PerformanceReviewId)
REFERENCES performance.PerformanceReview(PerformanceReviewId);
GO

ALTER TABLE performance.TrainingPlan
ADD CONSTRAINT FK_TrainingPlan_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE performance.TrainingPlan
ADD CONSTRAINT FK_TrainingPlan_RecommendedBy
FOREIGN KEY (RecommendedBy)
REFERENCES hr.Employee(EmployeeId);
GO


/***************************************************************************************************
Appraisal
***************************************************************************************************/

ALTER TABLE performance.Appraisal
ADD CONSTRAINT FK_Appraisal_PerformanceReview
FOREIGN KEY (PerformanceReviewId)
REFERENCES performance.PerformanceReview(PerformanceReviewId);
GO

ALTER TABLE performance.Appraisal
ADD CONSTRAINT FK_Appraisal_Employee
FOREIGN KEY (EmployeeId)
REFERENCES hr.Employee(EmployeeId);
GO

ALTER TABLE performance.Appraisal
ADD CONSTRAINT FK_Appraisal_PromotionDesignation
FOREIGN KEY (PromotionDesignationId)
REFERENCES org.Designation(DesignationId);
GO

ALTER TABLE performance.Appraisal
ADD CONSTRAINT FK_Appraisal_ApprovedBy
FOREIGN KEY (ApprovedBy)
REFERENCES hr.Employee(EmployeeId);
GO