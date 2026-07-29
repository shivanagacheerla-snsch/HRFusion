CREATE TABLE lookup.Relationship
(
    RelationshipId     INT IDENTITY(1,1) NOT NULL,

    RelationshipCode   VARCHAR(20) NOT NULL,

    RelationshipName   VARCHAR(100) NOT NULL,

    Description        VARCHAR(250) NULL,

    DisplayOrder       INT NOT NULL
        CONSTRAINT DF_Relationship_DisplayOrder DEFAULT(0),

    IsActive           BIT NOT NULL
        CONSTRAINT DF_Relationship_IsActive DEFAULT(1),

    CreatedBy          INT NOT NULL,

    CreatedDate        DATETIME2 NOT NULL
        CONSTRAINT DF_Relationship_CreatedDate DEFAULT(SYSDATETIME()),

    ModifiedBy         INT NULL,

    ModifiedDate       DATETIME2 NULL,

    CONSTRAINT PK_Relationship
        PRIMARY KEY CLUSTERED(RelationshipId),

    CONSTRAINT UQ_Relationship_Code
        UNIQUE(RelationshipCode),

    CONSTRAINT UQ_Relationship_Name
        UNIQUE(RelationshipName)
);
GO