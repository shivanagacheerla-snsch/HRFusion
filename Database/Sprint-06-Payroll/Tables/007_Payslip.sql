SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE payroll.Payslip
(
    PayslipId              INT IDENTITY(1,1) NOT NULL,

    PayrollId              INT NOT NULL,

    PayslipNumber          VARCHAR(30) NOT NULL,

    GeneratedDate          DATETIME NOT NULL DEFAULT(GETDATE()),

    GeneratedBy            VARCHAR(100) NOT NULL,

    EmailSent              BIT NOT NULL DEFAULT(0),

    EmailSentDate          DATETIME NULL,

    DownloadCount          INT NOT NULL DEFAULT(0),

    LastDownloadedDate     DATETIME NULL,

    Remarks                VARCHAR(500) NULL,

    IsActive               BIT NOT NULL DEFAULT(1),

    CreatedBy              VARCHAR(100) NOT NULL,

    CreatedDate            DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy             VARCHAR(100) NULL,

    ModifiedDate           DATETIME NULL,

    CONSTRAINT PK_Payslip
        PRIMARY KEY CLUSTERED (PayslipId),

    CONSTRAINT UQ_Payslip_PayrollId
        UNIQUE (PayrollId),

    CONSTRAINT UQ_Payslip_PayslipNumber
        UNIQUE (PayslipNumber),

    CONSTRAINT CK_Payslip_DownloadCount
        CHECK (DownloadCount >= 0)
);
GO