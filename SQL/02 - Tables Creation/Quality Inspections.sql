CREATE TABLE [dbo].[Quality Inspections] (
    [Inspection ID]       NCHAR (10)     NOT NULL,
    [Production Order ID] NCHAR (10)     NOT NULL,
    [Component ID]        NCHAR (10)     NOT NULL,
    [Inspection Date]     DATE           NOT NULL,
    [Quantity Inspected]  INT            NOT NULL,
    [Quantity Passed]     INT            NOT NULL,
    [Quantity Failed]     INT            NOT NULL,
    [Defect Description]  NVARCHAR (MAX) NULL,
    [Inspection Status]   NVARCHAR (50)  NOT NULL,
    [Inspection Name]     NVARCHAR (100) NOT NULL,
    CONSTRAINT [PK_Quality Inspections] PRIMARY KEY CLUSTERED ([Inspection ID] ASC),
    CONSTRAINT [FK_Quality Inspections_Components] FOREIGN KEY ([Component ID]) REFERENCES [dbo].[Components] ([Component ID]),
    CONSTRAINT [FK_Quality Inspections_Production Orders] FOREIGN KEY ([Production Order ID]) REFERENCES [dbo].[Production Orders] ([Production Order ID])
);


GO

