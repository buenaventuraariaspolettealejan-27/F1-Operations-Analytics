CREATE TABLE [dbo].[Production Orders] (
    [Production Order ID] NCHAR (10)    NOT NULL,
    [Component ID]        NCHAR (10)    NOT NULL,
    [Department ID]       NCHAR (10)    NOT NULL,
    [Order Date]          DATE          NOT NULL,
    [Planned Quantity]    INT           NOT NULL,
    [Completed Quantity]  INT           NOT NULL,
    [Order Status]        NVARCHAR (50) NOT NULL,
    [Due Date]            DATE          NOT NULL,
    CONSTRAINT [PK_Production Orders] PRIMARY KEY CLUSTERED ([Production Order ID] ASC),
    CONSTRAINT [FK_Production Orders_Components] FOREIGN KEY ([Component ID]) REFERENCES [dbo].[Components] ([Component ID]),
    CONSTRAINT [FK_Production Orders_Departments] FOREIGN KEY ([Department ID]) REFERENCES [dbo].[Departments] ([Department ID])
);


GO

