CREATE TABLE [dbo].[Department Budgets] (
    [Department Budget ID] NCHAR (10)     NOT NULL,
    [Department ID]        NCHAR (10)     NOT NULL,
    [Budget Period]        DATE           NOT NULL,
    [Budget Amount]        MONEY          NOT NULL,
    [Budget Notes]         NVARCHAR (MAX) NULL,
    CONSTRAINT [PK_Department Budgets] PRIMARY KEY CLUSTERED ([Department Budget ID] ASC),
    CONSTRAINT [FK_Department Budgets_Departments] FOREIGN KEY ([Department ID]) REFERENCES [dbo].[Departments] ([Department ID])
);


GO

