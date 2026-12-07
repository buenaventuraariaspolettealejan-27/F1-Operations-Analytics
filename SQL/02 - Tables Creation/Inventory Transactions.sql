CREATE TABLE [dbo].[Inventory Transactions] (
    [Transaction ID]          NCHAR (10)      NOT NULL,
    [Material ID]             NCHAR (10)      NOT NULL,
    [Transaction Type]        NVARCHAR (50)   NOT NULL,
    [Transaction Date]        DATE            NOT NULL,
    [Quantity]                DECIMAL (10, 2) NOT NULL,
    [Unit Cost]               MONEY           NOT NULL,
    [Reference Number]        NVARCHAR (50)   NULL,
    [Transaction Description] NVARCHAR (MAX)  NULL,
    CONSTRAINT [PK_Inventory Transactions] PRIMARY KEY CLUSTERED ([Transaction ID] ASC),
    CONSTRAINT [FK_Inventory Transactions_Materials] FOREIGN KEY ([Material ID]) REFERENCES [dbo].[Materials] ([Material ID])
);


GO

