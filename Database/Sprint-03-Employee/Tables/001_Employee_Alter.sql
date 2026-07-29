ALTER TABLE hr.Employee
DROP COLUMN ResignationDate;
GO

ALTER TABLE hr.Employee
DROP COLUMN RelievingDate;
GO

ALTER TABLE hr.Employee
DROP COLUMN ProfilePhotoPath;
GO

ALTER TABLE hr.Employee
ADD ExitDate DATE NULL;
GO

ALTER TABLE hr.Employee
ADD EmployeePhotoPath VARCHAR(500) NULL;
GO

ALTER TABLE hr.Employee
ADD EmployeeCategoryId INT NULL,
    JobTypeId INT NULL;
GO