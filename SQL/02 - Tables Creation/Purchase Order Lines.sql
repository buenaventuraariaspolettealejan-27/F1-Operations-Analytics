CREATE TABLE [dbo].[Purchase Order Lines] (
    [Purchase Order Line ID] NCHAR (10)      NOT NULL,
    [Purchase Order ID]      NCHAR (10)      NOT NULL,
    [Material ID]            NCHAR (10)      NOT NULL,
    [Quantity Ordered]       DECIMAL (10, 2) NOT NULL,
    [Unit Cost]              MONEY           NOT NULL,
    [Line Total]             AS              ([Quantity Ordered]*[Unit Cost]),
    CONSTRAINT [PK_Purchase Order Lines] PRIMARY KEY CLUSTERED ([Purchase Order Line ID] ASC),
    CONSTRAINT [FK_Purchase Order Lines_Materials] FOREIGN KEY ([Material ID]) REFERENCES [dbo].[Materials] ([Material ID]),
    CONSTRAINT [FK_Purchase Order Lines_Purchase Orders] FOREIGN KEY ([Purchase Order ID]) REFERENCES [dbo].[Purchase Orders] ([Purchase Order ID])
);


GO

