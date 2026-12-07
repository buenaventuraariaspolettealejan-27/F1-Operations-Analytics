CREATE TABLE [dbo].[Material Usage] (
    [Material Usage ID]   NCHAR (10)      NOT NULL,
    [Production Order ID] NCHAR (10)      NOT NULL,
    [Material ID]         NCHAR (10)      NOT NULL,
    [Quantity Used]       DECIMAL (10, 2) NOT NULL,
    [Unit Cost]           MONEY           NOT NULL,
    [Total Material Cost] AS              ([Quantity Used]*[Unit Cost]),
    [Usage Date]          DATE            NOT NULL,
    CONSTRAINT [PK_Material Usage] PRIMARY KEY CLUSTERED ([Material Usage ID] ASC),
    CONSTRAINT [FK_Material Usage_Materials] FOREIGN KEY ([Material ID]) REFERENCES [dbo].[Materials] ([Material ID]),
    CONSTRAINT [FK_Material Usage_Production Orders] FOREIGN KEY ([Production Order ID]) REFERENCES [dbo].[Production Orders] ([Production Order ID])
);


GO

