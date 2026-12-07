CREATE TABLE [dbo].[Production Costs] (
    [Production Cost ID]    NCHAR (10)     NOT NULL,
    [Production Order ID]   NCHAR (10)     NOT NULL,
    [Department ID]         NCHAR (10)     NOT NULL,
    [Cost Date]             DATE           NOT NULL,
    [Labor Cost]            MONEY          NOT NULL,
    [Machine Cost]          MONEY          NOT NULL,
    [Overhead Cost]         MONEY          NOT NULL,
    [Total Production Cost] AS             (([Labor Cost]+[Machine Cost])+[Overhead Cost]),
    [Cost Description]      NVARCHAR (MAX) NULL,
    CONSTRAINT [PK_Production Costs] PRIMARY KEY CLUSTERED ([Production Cost ID] ASC),
    CONSTRAINT [FK_Production Costs_Departments] FOREIGN KEY ([Department ID]) REFERENCES [dbo].[Departments] ([Department ID]),
    CONSTRAINT [FK_Production Costs_Production Orders] FOREIGN KEY ([Production Order ID]) REFERENCES [dbo].[Production Orders] ([Production Order ID])
);


GO

