CREATE TABLE [dbo].[Machines] (
    [Machine ID]        NCHAR (10)    NOT NULL,
    [Machine Name]      NVARCHAR (50) NOT NULL,
    [Machine Type]      NVARCHAR (50) NOT NULL,
    [Department ID]     NCHAR (10)    NOT NULL,
    [Purchase Cost]     MONEY         NOT NULL,
    [Installation Date] DATE          NULL,
    [Is Active]         BIT           NULL,
    CONSTRAINT [PK_Machines] PRIMARY KEY CLUSTERED ([Machine ID] ASC),
    CONSTRAINT [FK_Machines_Departments] FOREIGN KEY ([Department ID]) REFERENCES [dbo].[Departments] ([Department ID])
);


GO

