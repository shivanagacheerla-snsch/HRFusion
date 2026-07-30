SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE recruitment.CandidateDocument
(
    CandidateDocumentId         INT IDENTITY(1,1) NOT NULL,

    CandidateId                 INT NOT NULL,

    DocumentTypeId              INT NOT NULL,

    FileName                    VARCHAR(255) NOT NULL,

    OriginalFileName            VARCHAR(255) NOT NULL,

    FileExtension               VARCHAR(20) NOT NULL,

    FilePath                    VARCHAR(1000) NOT NULL,

    FileSizeKB                  INT NULL,

    UploadedDate                DATETIME NOT NULL DEFAULT(GETDATE()),

    Remarks                     VARCHAR(500) NULL,

    IsActive                    BIT NOT NULL DEFAULT(1),

    CreatedBy                   VARCHAR(100) NOT NULL,

    CreatedDate                 DATETIME NOT NULL DEFAULT(GETDATE()),

    ModifiedBy                  VARCHAR(100) NULL,

    ModifiedDate                DATETIME NULL,

    CONSTRAINT PK_CandidateDocument
        PRIMARY KEY CLUSTERED (CandidateDocumentId),

    CONSTRAINT CK_CandidateDocument_FileSize
        CHECK
        (
            FileSizeKB IS NULL
            OR FileSizeKB > 0
        ),

    CONSTRAINT CK_CandidateDocument_FileExtension
        CHECK
        (
            FileExtension IN
            (
                '.PDF',
                '.DOC',
                '.DOCX',
                '.JPG',
                '.JPEG',
                '.PNG'
            )
        )
);
GO