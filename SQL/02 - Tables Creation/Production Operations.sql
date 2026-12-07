CREATE TABLE [dbo].[Production Operations] (
    [Operation ID]        NCHAR (10)    NOT NULL,
    [Production Order ID] NCHAR (10)    NOT NULL,
    [Machine ID]          NCHAR (10)    NOT NULL,
    [Operation Name]      NVARCHAR (50) NOT NULL,
    [Start Date]          DATE          NOT NULL,
    [End Date]            DATE          NULL,
    [Actual Hours]        REAL          NOT NULL,
    [Operation Status]    NVARCHAR (50) NOT NULL,
    CONSTRAINT [PK_Production Operations] PRIMARY KEY CLUSTERED ([Operation ID] ASC),
    CONSTRAINT [FK_Production Operations_Machines] FOREIGN KEY ([Machine ID]) REFERENCES [dbo].[Machines] ([Machine ID]),
    CONSTRAINT [FK_Production Operations_Production Orders] FOREIGN KEY ([Production Order ID]) REFERENCES [dbo].[Production Orders] ([Production Order ID])
);


GO

