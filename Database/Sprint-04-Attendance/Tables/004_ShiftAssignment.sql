SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE attendance.ShiftAssignment
(
    ShiftAssignmentId       INT IDENTITY(1,1) NOT NULL,

    EmployeeId              INT NOT NULL,

    ShiftId                 INT NOT NULL,

    EffectiveFrom           DATE NOT NULL,

    EffectiveTo             DATE NULL,

    IsDefaultShift          BIT NOT NULL DEFAULT(1),

    Remarks                 VARCHAR(500) NULL,

    IsActive                BIT NOT NULL DEFAULT(1),

    CreatedBy               VARCHAR(100) NOT NULL,
    CreatedDate             DATETIME NOT NULL DEFAULT(GETDATE()),
    ModifiedBy              VARCHAR(100) NULL,
    ModifiedDate            DATETIME NULL,

    CONSTRAINT PK_ShiftAssignment
        PRIMARY KEY CLUSTERED (ShiftAssignmentId),

    CONSTRAINT CK_ShiftAssignment_EffectiveDates
        CHECK (EffectiveTo IS NULL OR EffectiveTo >= EffectiveFrom)
);
GO