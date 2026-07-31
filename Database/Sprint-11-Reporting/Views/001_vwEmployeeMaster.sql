SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE VIEW reporting.vwEmployeeMaster
AS

SELECT

    E.EmployeeId,
    E.EmployeeCode,

    E.FirstName,
    E.MiddleName,
    E.LastName,

    CONCAT(
        E.FirstName,
        CASE
            WHEN ISNULL(E.MiddleName,'')='' THEN ''
            ELSE ' ' + E.MiddleName
        END,
        ' ' + E.LastName
    ) AS EmployeeName,

    E.GenderId,
    G.GenderName,

    E.MaritalStatusId,
    MS.MaritalStatusName,

    E.DateOfBirth,

    E.OfficialMobile MobileNumber,
    E.OfficialEmail EmailAddress,

    E.CompanyId,
    C.CompanyName,

    E.DepartmentId,
    D.DepartmentName,

    E.DesignationId,
    DG.DesignationName,

    E.EmploymentStatusId,
    ES.EmploymentStatusName,

    E.JoiningDate,

    E.IsActive,

    E.CreatedDate

FROM hr.Employee E

INNER JOIN org.Company C
ON E.CompanyId = C.CompanyId

INNER JOIN org.Department D
ON E.DepartmentId = D.DepartmentId

INNER JOIN org.Designation DG
ON E.DesignationId = DG.DesignationId

INNER JOIN lookup.Gender G
ON E.GenderId = G.GenderId

INNER JOIN lookup.MaritalStatus MS
ON E.MaritalStatusId = MS.MaritalStatusId

INNER JOIN lookup.EmploymentStatus ES
ON E.EmploymentStatusId = ES.EmploymentStatusId;
GO