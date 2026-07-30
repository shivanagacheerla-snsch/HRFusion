SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

/***************************************************************************************************
Goal
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_Goal_GoalCategory
ON performance.Goal (GoalCategory);
GO

CREATE NONCLUSTERED INDEX IX_Goal_IsActive
ON performance.Goal (IsActive);
GO


/***************************************************************************************************
EmployeeGoal
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_EmployeeGoal_EmployeeId
ON performance.EmployeeGoal (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeGoal_GoalId
ON performance.EmployeeGoal (GoalId);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeGoal_AssignedBy
ON performance.EmployeeGoal (AssignedBy);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeGoal_GoalYear
ON performance.EmployeeGoal (GoalYear);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeGoal_GoalStatus
ON performance.EmployeeGoal (GoalStatus);
GO

CREATE NONCLUSTERED INDEX IX_EmployeeGoal_IsActive
ON performance.EmployeeGoal (IsActive);
GO


/***************************************************************************************************
PerformanceReview
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_PerformanceReview_EmployeeId
ON performance.PerformanceReview (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceReview_ReviewerId
ON performance.PerformanceReview (ReviewerId);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceReview_ReviewYear
ON performance.PerformanceReview (ReviewYear);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceReview_ReviewPeriod
ON performance.PerformanceReview (ReviewPeriod);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceReview_ReviewStatus
ON performance.PerformanceReview (ReviewStatus);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceReview_IsActive
ON performance.PerformanceReview (IsActive);
GO


/***************************************************************************************************
PerformanceRating
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_PerformanceRating_PerformanceReviewId
ON performance.PerformanceRating (PerformanceReviewId);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceRating_RatingCategory
ON performance.PerformanceRating (RatingCategory);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceRating_IsActive
ON performance.PerformanceRating (IsActive);
GO


/***************************************************************************************************
PerformanceFeedback
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_PerformanceFeedback_PerformanceReviewId
ON performance.PerformanceFeedback (PerformanceReviewId);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceFeedback_FeedbackType
ON performance.PerformanceFeedback (FeedbackType);
GO

CREATE NONCLUSTERED INDEX IX_PerformanceFeedback_IsActive
ON performance.PerformanceFeedback (IsActive);
GO


/***************************************************************************************************
TrainingPlan
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_TrainingPlan_PerformanceReviewId
ON performance.TrainingPlan (PerformanceReviewId);
GO

CREATE NONCLUSTERED INDEX IX_TrainingPlan_EmployeeId
ON performance.TrainingPlan (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_TrainingPlan_RecommendedBy
ON performance.TrainingPlan (RecommendedBy);
GO

CREATE NONCLUSTERED INDEX IX_TrainingPlan_TrainingStatus
ON performance.TrainingPlan (TrainingStatus);
GO

CREATE NONCLUSTERED INDEX IX_TrainingPlan_Priority
ON performance.TrainingPlan (Priority);
GO

CREATE NONCLUSTERED INDEX IX_TrainingPlan_IsActive
ON performance.TrainingPlan (IsActive);
GO


/***************************************************************************************************
Appraisal
***************************************************************************************************/

CREATE NONCLUSTERED INDEX IX_Appraisal_PerformanceReviewId
ON performance.Appraisal (PerformanceReviewId);
GO

CREATE NONCLUSTERED INDEX IX_Appraisal_EmployeeId
ON performance.Appraisal (EmployeeId);
GO

CREATE NONCLUSTERED INDEX IX_Appraisal_PromotionDesignationId
ON performance.Appraisal (PromotionDesignationId);
GO

CREATE NONCLUSTERED INDEX IX_Appraisal_ApprovedBy
ON performance.Appraisal (ApprovedBy);
GO

CREATE NONCLUSTERED INDEX IX_Appraisal_AppraisalYear
ON performance.Appraisal (AppraisalYear);
GO

CREATE NONCLUSTERED INDEX IX_Appraisal_AppraisalStatus
ON performance.Appraisal (AppraisalStatus);
GO

CREATE NONCLUSTERED INDEX IX_Appraisal_IsActive
ON performance.Appraisal (IsActive);
GO